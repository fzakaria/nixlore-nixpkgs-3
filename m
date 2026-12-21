From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] linux/kernel: validate disabled and hexadecimal settings using Kconfig types
Date: Mon, 21 Dec 2026 23:11:51 +0000
Message-ID: <605757.patch.1ac1e424dc0d@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/1ac1e424dc0d8471e1a156362a513532b4069cb7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accept an omitted boolean or tristate requested as n when its
dependencies are unmet. Still diagnose unknown names so a typo cannot
silently pass. Accept hexadecimal values with or without the 0x prefix.

Assisted-by: Codex with GPT-6.3-astra
---
 doc/packages/linux.section.md                 |  4 ++++
 .../linux/kernel/generate-config.py           | 13 ++++++++++++
 .../linux/kernel/test-generate-config.py      | 21 +++++++++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 60fb4d25384f..b905fab1b334 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -19,6 +19,10 @@ With `autoModules = true`, the builder requests modules wherever possible unless
 Set `preferBuiltin = true` to keep built-in defaults when automatically selecting modules.
 Kconfig still enforces dependencies. For example, a driver that depends on a module may itself only be available as a module.
 
+The builder checks the resulting configuration against your settings.
+An explicit `lib.kernel.no` is satisfied if Kconfig omits a known boolean or tristate option because its dependencies are disabled.
+Unknown options still produce an error unless marked with `lib.kernel.option` or covered by `ignoreConfigErrors`.
+
 :::{.example #ex-overriding-kernel-derivation}
 
 # Overriding the kernel derivation
diff --git a/pkgs/os-specific/linux/kernel/generate-config.py b/pkgs/os-specific/linux/kernel/generate-config.py
index 483eb512da90..1eea3a3602ea 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.py
+++ b/pkgs/os-specific/linux/kernel/generate-config.py
@@ -97,6 +97,8 @@ def merge(seed, settings, types, choices, transitional, auto_modules, prefer_bui
             continue  # Report unknown options together during validation.
         if kind == "string":
             value = '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'
+        elif kind == "hex" and re.fullmatch(r"[0-9A-Fa-f]+", value):
+            value = "0x" + value
         yield f"CONFIG_{name}={value}"
 
 
@@ -112,8 +114,19 @@ def check(config, settings, types, ignore_errors):
     failed = False
     for name, (wanted, optional) in sorted(settings.items()):
         got = actual.get(name)
+        # Kconfig omits disabled options when their dependencies are unmet.
+        # Still catch misspelled or removed symbols, even for an explicit n.
+        if got is None and wanted == "n" and types.get(name) in ("bool", "tristate"):
+            continue
         if got == wanted:
             continue
+        if (
+            types.get(name) == "hex"
+            and got is not None
+            and re.fullmatch(r"[0-9a-fA-F]+", wanted)
+            and got == "0x" + wanted
+        ):
+            continue
         if got is None:
             reason = "unmet dependencies" if name in types else "unknown symbol"
             message = f"unused option: {name} ({reason}, wanted {wanted!r})"
diff --git a/pkgs/os-specific/linux/kernel/test-generate-config.py b/pkgs/os-specific/linux/kernel/test-generate-config.py
index d8e74197b16a..3f9ef8deb562 100644
--- a/pkgs/os-specific/linux/kernel/test-generate-config.py
+++ b/pkgs/os-specific/linux/kernel/test-generate-config.py
@@ -78,6 +78,27 @@ ADDR hex 0
                 self.write(".config", config)
                 self.run_generator("check")
 
+    def test_validation(self):
+        self.settings("DRIVER n\nMISSING n\nOPTIONAL? y\nSIZE 1\nTEXT value\n")
+        self.write(".config", 'CONFIG_SIZE=0\nCONFIG_TEXT=""\n')
+        errors = self.run_generator("check", success=False)
+        self.assertNotIn("DRIVER", errors)
+        self.assertIn("error: unused option: MISSING", errors)
+        self.assertIn("warning: unused option: OPTIONAL", errors)
+        self.assertIn("wanted '1', got '0'", errors)
+        self.assertIn("wanted 'value', got ''", errors)
+        self.env["ignoreConfigErrors"] = "1"
+        self.assertNotIn("error:", self.run_generator("check"))
+
+    def test_legacy_overrides(self):
+        self.settings("TEXT one\nTEXT two words # comment\nADDR ff", TEXT="original")
+        config = self.merge()
+        self.assertEqual(config, 'CONFIG_TEXT="two words"\nCONFIG_ADDR=0xff\n')
+        self.write(".config", config)
+        self.run_generator("check")
+        self.settings("TEXT? ok\nBAD=value")
+        self.assertIn("line 2", self.run_generator("merge", success=False))
+
     def test_choices(self):
         self.write("defconfig", "CONFIG_FIRST=y\nCONFIG_OTHER=y\n")
         self.settings("SECOND y")
