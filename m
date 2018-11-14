From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-version: use version_ instead of version
Date: Wed, 14 Nov 2018 20:14:35 +0000
Message-ID: <50364.patch.7f2756cd5727@nixpkgs.nixlore.dev>
In-Reply-To: <50364@nixpkgs.nixlore.dev>
References: <50364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50364/commits/7f2756cd57278925cb385d6c034c8dea05ab1752
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: 1e99582eaff5605947b8e9cdef7d440df8cf7ba3
---
 nixos/modules/installer/tools/nixos-version.sh | 2 +-
 nixos/modules/installer/tools/tools.nix        | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
index 190c49a33ec6..2ac3078b5c12 100644
--- a/nixos/modules/installer/tools/nixos-version.sh
+++ b/nixos/modules/installer/tools/nixos-version.sh
@@ -9,6 +9,6 @@ case "$1" in
     echo "@revision@"
     ;;
   *)
-    echo "@version@ (@codeName@)"
+    echo "@version_@ (@codeName@)"
     ;;
 esac
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index af0a3a2fcc88..6b89fc4123d8 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -49,7 +49,8 @@ let
   nixos-version = makeProg {
     name = "nixos-version";
     src = ./nixos-version.sh;
-    inherit (config.system.nixos) version codeName revision;
+    version_ = config.system.nixos.version;
+    inherit (config.system.nixos) codeName revision;
   };
 
   nixos-enter = makeProg {
