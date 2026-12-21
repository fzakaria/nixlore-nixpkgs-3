From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] linux/kernel: keep the defconfig choice when an override is unavailable
Date: Mon, 21 Dec 2026 23:11:59 +0000
Message-ID: <605757.patch.aa7571f727cb@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/aa7571f727cb09a0c372b43f8cd21399c3c0a74b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex with GPT-6.3-astra
---
 .../linux/kernel/common-config.nix            |  1 -
 .../linux/kernel/generate-config.py           |  4 ++-
 pkgs/os-specific/linux/kernel/generic.nix     |  5 ++-
 .../kernel/kconfig-choice-fallback.patch      | 26 ++++++++++++++
 .../linux/kernel/test-generate-config.py      | 35 ++++++++++++++++++-
 5 files changed, 67 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/kconfig-choice-fallback.patch

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index a0d6d435e9f9..b48b823bf7c6 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -272,7 +272,6 @@ let
 
     timer = {
       # Enable Full Dynticks System.
-      # NO_HZ_FULL depends on HAVE_VIRT_CPU_ACCOUNTING_GEN depends on 64BIT
       NO_HZ_FULL = lib.mkIf stdenv.hostPlatform.is64bit yes;
     };
 
diff --git a/pkgs/os-specific/linux/kernel/generate-config.py b/pkgs/os-specific/linux/kernel/generate-config.py
index b75224402f21..98ad6248828f 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.py
+++ b/pkgs/os-specific/linux/kernel/generate-config.py
@@ -77,7 +77,9 @@ def merge(seed, settings, types, choices, transitional, auto_modules, prefer_bui
 
     for line in seed:
         name, value = parse_line(line)
-        if name in settings or choices.get(name) in selected:
+        # Kconfig prefers the last visible choice. Keep the seed as a fallback
+        # when the requested member turns out to have unmet dependencies.
+        if name in settings:
             continue
         # Leave automatic module selection to Kconfig, which knows whether
         # modules are available and whether a dependency forces a built-in.
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 30a5919e4de1..65316e809678 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -141,7 +141,10 @@ lib.makeOverridable (
       inherit version;
       inherit (kernel) src depsBuildBuild;
       nativeBuildInputs = kernel.configBuildInputs;
-      patches = kernel.commonPatches ++ [ ./nixpkgs-config.patch ];
+      patches =
+        kernel.commonPatches
+        ++ [ ./nixpkgs-config.patch ]
+        ++ lib.optional (lib.versionOlder version "6.11") ./kconfig-choice-fallback.patch;
       postPatch = "patchShebangs scripts";
 
       env = {
diff --git a/pkgs/os-specific/linux/kernel/kconfig-choice-fallback.patch b/pkgs/os-specific/linux/kernel/kconfig-choice-fallback.patch
new file mode 100644
index 000000000000..3af0f872f805
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/kconfig-choice-fallback.patch
@@ -0,0 +1,26 @@
+Before Linux 6.11 a choice remembers only the last selected member.
+The generator writes the seed first and rejects conflicting overrides.
+If the override is invisible, use the visible seed before the default.
+
+--- a/scripts/kconfig/confdata.c
++++ b/scripts/kconfig/confdata.c
+@@ -510,5 +510,5 @@
+ 			case yes:
+-				if (cs->def[def].tri != no)
++				if (cs->def[def].tri == mod)
+ 					conf_warning("override: %s changes choice state", sym->name);
+ 				cs->def[def].val = sym;
+ 				break;
+--- a/scripts/kconfig/symbol.c
++++ b/scripts/kconfig/symbol.c
+@@ -302,4 +302,10 @@
+ 	if (def_sym && def_sym->visible != no)
+ 		return def_sym;
++	if (def_sym) {
++		expr_list_for_each_sym(prop->expr, e, def_sym)
++			if (def_sym->visible == yes && sym_has_value(def_sym) &&
++			    def_sym->def[S_DEF_USER].tri == yes)
++				return def_sym;
++	}
+ 
+ 	def_sym = sym_choice_default(sym);
diff --git a/pkgs/os-specific/linux/kernel/test-generate-config.py b/pkgs/os-specific/linux/kernel/test-generate-config.py
index 7b50068bb849..a5a4c06a2404 100644
--- a/pkgs/os-specific/linux/kernel/test-generate-config.py
+++ b/pkgs/os-specific/linux/kernel/test-generate-config.py
@@ -102,7 +102,9 @@ ADDR hex 0
     def test_choices(self):
         self.write("defconfig", "CONFIG_FIRST=y\nCONFIG_OTHER=y\n")
         self.settings("SECOND y")
-        self.assertEqual(self.merge(), "CONFIG_OTHER=y\nCONFIG_SECOND=y\n")
+        self.assertEqual(
+            self.merge(), "CONFIG_FIRST=y\nCONFIG_OTHER=y\nCONFIG_SECOND=y\n"
+        )
         self.settings("FIRST y\nSECOND y")
         self.assertIn("FIRST and SECOND", self.run_generator("merge", success=False))
 
@@ -136,6 +138,37 @@ ADDR hex 0
         self.run_generator("check")
         return (self.root / ".config").read_text().splitlines()
 
+    @unittest.skipUnless("KCONFIG_CONF" in os.environ, "requires patched Kconfig")
+    def test_choice_fallback(self):
+        self.write(
+            "Kconfig",
+            """\
+config MODULES
+    bool "Modules"
+    modules
+choice
+    prompt "Timer tick handling"
+config PERIODIC
+    bool "Periodic"
+config IDLE
+    bool "Tickless idle"
+config FULL
+    bool "Full dynticks"
+    depends on SMP
+endchoice
+config SMP
+    bool "SMP"
+""",
+        )
+        seed = "CONFIG_IDLE=y\n# CONFIG_FULL is not set\n"
+        self.settings("FULL? y")
+        self.assertIn("CONFIG_IDLE=y", self.run_kconfig(seed))
+        self.assertIn("unmet dependencies", self.run_generator("check"))
+        self.settings(FULL="y", SMP="y")
+        self.assertIn("CONFIG_FULL=y", self.run_kconfig(seed))
+        self.settings("FULL? y", IDLE="n")
+        self.assertIn("CONFIG_PERIODIC=y", self.run_kconfig(seed))
+
     @unittest.skipUnless("KCONFIG_CONF" in os.environ, "requires patched Kconfig")
     def test_transitional_module(self):
         if "SYMBOL_TRANS" not in Path("scripts/kconfig/expr.h").read_text():
