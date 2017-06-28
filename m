From: "Luke Gorrie" <luke@snabb.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] pharo: More quoting
Date: Wed, 28 Jun 2017 09:32:32 +0000
Message-ID: <26924.patch.86d3b59a951c@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924/commits/86d3b59a951ccb0cd6d1750a002d0f5a951774da
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/vm/build-vm.nix     | 2 +-
 pkgs/development/pharo/wrapper/pharo-vm.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
index e2ed4dcb2392..2f2db1293c72 100644
--- a/pkgs/development/pharo/vm/build-vm.nix
+++ b/pkgs/development/pharo/vm/build-vm.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
   # Note: --with-vmcfg configure option is broken so copy plugin specs to ./
   preConfigure = ''
     cd opensmalltalk-vm
-    cp build.${flavor}/pharo.cog.spur/plugins.{ext,int} .
+    cp build."${flavor}"/pharo.cog.spur/plugins.{ext,int} .
   '';
 
   # (No special build phase.)
diff --git a/pkgs/development/pharo/wrapper/pharo-vm.sh b/pkgs/development/pharo/wrapper/pharo-vm.sh
index 7ccab99cd763..d5bd1a2d8018 100644
--- a/pkgs/development/pharo/wrapper/pharo-vm.sh
+++ b/pkgs/development/pharo/wrapper/pharo-vm.sh
@@ -53,5 +53,5 @@ fi
 
 # Run the VM
 set -f
-exec -- ${vm} $@
+exec -- "${vm}" "$@"
 
