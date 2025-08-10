From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gz-tools: set setup-hook for plugins
Date: Sun, 10 Aug 2025 13:34:57 +0000
Message-ID: <432526.patch.2845659861d5@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526/commits/2845659861d591891948c4831a991ce05cf78cde
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-tools/package.nix   | 2 ++
 pkgs/by-name/gz/gz-tools/setup-hook.sh | 9 +++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-tools/setup-hook.sh

diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
index f5a40674f838..918397b667e7 100644
--- a/pkgs/by-name/gz/gz-tools/package.nix
+++ b/pkgs/by-name/gz/gz-tools/package.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  setupHook = ./setup-hook.sh;
+
   __structuredAttrs = true;
   strictDeps = true;
 
diff --git a/pkgs/by-name/gz/gz-tools/setup-hook.sh b/pkgs/by-name/gz/gz-tools/setup-hook.sh
new file mode 100644
index 000000000000..44dc58b32677
--- /dev/null
+++ b/pkgs/by-name/gz/gz-tools/setup-hook.sh
@@ -0,0 +1,9 @@
+# shellcheck shell=bash
+
+_addGzConfigPath() {
+  if [ -d "$1/share/gz" ]; then
+    addToSearchPath GZ_CONFIG_PATH "$1/share/gz"
+  fi
+}
+
+addEnvHooks "$targetOffset" _addGzConfigPath
