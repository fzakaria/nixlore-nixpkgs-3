From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] bcachefs-tools: reenable doCheck
Date: Sun, 13 Dec 2026 15:54:49 +0000
Message-ID: <601905.patch.deae17a1bb83@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/deae17a1bb83aedc6dc319e7fa66c017ed86b255
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was disabled by 90f01b1c5522347f32ad950fb198dbd9a62e1da0
("bcachefs-tools: disable tests") but since somewhere between versions
1.9 and 1.11, the UAPI testing code was removed from the repository so
tests can now be run even if the host kernel doesn't have a bcachefs
module.

The file and variable in the code that is removed by this commit no
longer exist.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 81dfb227985b..6992b58e2abe 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -125,14 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMGENERATORDIR = "${placeholder "out"}/lib/systemd/system-generators";
   };
 
-  # FIXME: Try enabling this once the default linux kernel is at least 6.7
-  doCheck = false; # needs bcachefs module loaded on builder
-
-  preCheck = lib.optionalString (!fuseSupport) ''
-    rm tests/test_fuse.py
-  '';
-  checkFlags = [ "BCACHEFS_TEST_USE_VALGRIND=no" ];
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     udevCheckHook
