From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] wip
Date: Fri, 10 Nov 2017 02:23:09 +0000
Message-ID: <31463.patch.a0d126182c09@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/a0d126182c0945cefcf9c595acadb9cde36b11c1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/config.nix        | 11 +++++++++++
 pkgs/os-specific/linux/kernel/manual-config.nix |  3 ++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index 1358c6da2e0a..eaea2ffe914c 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -3,6 +3,17 @@
 # , srcRoot
 # }:
 {
+  # runCommand = name: env: buildCommand:
+  readConfig = configfile: import (runCommand "config.nix" {} ''
+    echo "{" > "$out"
+    while IFS='=' read key val; do
+      [ "x''${key#CONFIG_}" != "x$key" ] || continue
+      no_firstquote="''${val#\"}";
+      echo '  "'"$key"'" = "'"''${no_firstquote%\"}"'";' >> "$out"
+    done < "${configfile}"
+    echo "}" >> $out
+  '').outPath;
+
   patchKconfig = ''
         # Patch kconfig to print "###" after every question so that
         # generate-config.pl from the generic builder can answer them.
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 14a887099fd6..9a894c90e245 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -6,6 +6,7 @@
 }:
 
 let
+  # TODO import from config
   readConfig = configfile: import (runCommand "config.nix" {} ''
     echo "{" > "$out"
     while IFS='=' read key val; do
@@ -31,7 +32,7 @@ in {
   # Patches for cross compiling only
   crossKernelPatches ? [],
   # The native kernel .config file
-  configfile ? null,
+  configfile,
   # The cross kernel .config file
   crossConfigfile ? configfile,
   # Manually specified nixexpr representing the config
