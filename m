From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] linux/kernel: validate legacy overrides migrated by Kconfig
Date: Mon, 21 Dec 2026 23:11:52 +0000
Message-ID: <605757.patch.225ef755f437@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/225ef755f437b7efad0e7980beef2ea5e68269d3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kconfig reads transitional names but writes only their replacements.
Validate legacy values against the original symbol type so extraConfig
and structuredExtraConfig can still use old names. An explicit
replacement takes precedence.

Assisted-by: Codex with GPT-6.3-astra
---
 .../linux/kernel/generate-config.py           | 21 +++++++++++++++++--
 .../linux/kernel/test-generate-config.py      | 18 ++++++++++++++++
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generate-config.py b/pkgs/os-specific/linux/kernel/generate-config.py
index 1eea3a3602ea..b75224402f21 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.py
+++ b/pkgs/os-specific/linux/kernel/generate-config.py
@@ -102,7 +102,7 @@ def merge(seed, settings, types, choices, transitional, auto_modules, prefer_bui
         yield f"CONFIG_{name}={value}"
 
 
-def check(config, settings, types, ignore_errors):
+def check(config, settings, types, transitional, ignore_errors):
     actual = {}
     for line in config:
         name, value = parse_line(line)
@@ -127,7 +127,23 @@ def check(config, settings, types, ignore_errors):
             and got == "0x" + wanted
         ):
             continue
-        if got is None:
+        if name in transitional:
+            # Only the replacement can appear in .config. It can also have
+            # its own override, so validate the input independently.
+            kind = types[name]
+            if re.fullmatch(
+                {
+                    "bool": "[yn]",
+                    "tristate": "[ymn]",
+                    "integer": "-?(0|[1-9][0-9]*)",
+                    "hex": "(0[xX])?[0-9a-fA-F]+",
+                    "string": ".*",
+                }[kind],
+                wanted,
+            ):
+                continue
+            message = f"invalid {kind} for transitional option {name}: {wanted!r}"
+        elif got is None:
             reason = "unmet dependencies" if name in types else "unknown symbol"
             message = f"unused option: {name} ({reason}, wanted {wanted!r})"
         else:
@@ -150,6 +166,7 @@ def main(mode):
             Path(".config").read_text().splitlines(),
             settings,
             types,
+            transitional,
             os.environ.get("ignoreConfigErrors") == "1",
         )
 
diff --git a/pkgs/os-specific/linux/kernel/test-generate-config.py b/pkgs/os-specific/linux/kernel/test-generate-config.py
index 3f9ef8deb562..7b50068bb849 100644
--- a/pkgs/os-specific/linux/kernel/test-generate-config.py
+++ b/pkgs/os-specific/linux/kernel/test-generate-config.py
@@ -166,6 +166,24 @@ config NEW_TEXT
         )
         self.assertNotIn("CONFIG_DRIVER=m", self.run_kconfig(""))
         self.assertIn("CONFIG_DRIVER=m", self.run_kconfig("CONFIG_OLD_NAME=m\n"))
+        self.settings("OLD_NAME m", OLD_TEXT="legacy # value")
+        config = self.run_kconfig("# CONFIG_OLD_NAME is not set\n")
+        self.assertIn("CONFIG_DRIVER=m", config)
+        self.assertIn('CONFIG_NEW_TEXT="legacy # value"', config)
+        self.assertFalse(any("CONFIG_OLD_" in line for line in config))
+        self.settings("OLD_TEXT legacy", OLD_NAME="n", NEW_TEXT="current")
+        config = self.run_kconfig("CONFIG_OLD_NAME=m\n")
+        self.assertNotIn("CONFIG_DRIVER=m", config)
+        self.assertIn("# CONFIG_NEW_NAME is not set", config)
+        self.assertIn('CONFIG_NEW_TEXT="current"', config)
+        self.settings("OLD_NAME? y")
+        self.assertIn("CONFIG_NEW_NAME=y", self.run_kconfig(""))
+
+    def test_invalid_transitional_value(self):
+        self.write(".nixpkgs-symbols", "OLD bool 0 transitional\n")
+        self.settings("OLD m")
+        self.write(".config", "")
+        self.assertIn("invalid bool", self.run_generator("check", success=False))
 
     @unittest.skipUnless("KCONFIG_CONF" in os.environ, "requires patched Kconfig")
     def test_dependent_defaults(self):
