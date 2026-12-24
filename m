From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] bcachefs-tools: reenable doCheck
Date: Thu, 24 Dec 2026 09:40:59 +0000
Message-ID: <606832.patch.5e70570155b6@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/5e70570155b6d20091823c08411357faf8e30890
X-GitHub-Login: vcunat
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

(cherry picked from commit 449321d7f3f9d10c9c57c962374d416708f769e0)
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 2a6dbd64d46e..91d8b0956d73 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -121,14 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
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
