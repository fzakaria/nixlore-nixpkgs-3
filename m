From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] virtualbox: Set depmod path to /do_not_use_depmod.
Date: Fri, 17 Aug 2012 11:07:16 +0000
Message-ID: <109.patch.e32d7843da1d@nixpkgs.nixlore.dev>
In-Reply-To: <109@nixpkgs.nixlore.dev>
References: <109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109/commits/e32d7843da1dd53cde43c938cb83c109f57de0b0
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts/depmod.sh checks whether the path in $DEPMOD is executable and only
executes it if that's the case. So, by setting DEPMOD to "/do_not_use_depmod"
the destination path doesn't exist _and_ thus isn't executable aswell.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index f0b9e7d078e6..16ff38b4bcba 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
       name="$(basename "$mod")"
       export INSTALL_MOD_PATH="$out"
       export INSTALL_MOD_DIR=misc
-      make -C "$MODULES_BUILD_DIR" "M=$mod" DEPMOD= modules_install
+      make -C "$MODULES_BUILD_DIR" "M=$mod" DEPMOD=/do_not_use_depmod modules_install
     done
 
     # Create wrapper script
