From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: apply CVE-2018-20685 patch
Date: Sun, 13 Jan 2019 21:43:11 +0000
Message-ID: <53899.patch.fb83c49e04c8@nixpkgs.nixlore.dev>
In-Reply-To: <53899@nixpkgs.nixlore.dev>
References: <53899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53899/commits/fb83c49e04c857bc31e6a926d4fdfe8b7cda5488
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And modified to remove the CVS headers

(cherry picked from commit 6d3a653f10489158e9b3c223f16c8db9b0e7bc50)
---
 pkgs/tools/networking/openssh/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 96bc2c56ece8..ea0de969c192 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, zlib, openssl, libedit, pkgconfig, pam, autoreconfHook
+{ stdenv, fetchurl, fetchpatch, zlib, openssl, libedit, pkgconfig, pam, autoreconfHook, patchutils
 , etcDir ? null
 , hpnSupport ? false
 , withKerberos ? true
@@ -49,6 +49,20 @@ stdenv.mkDerivation rec {
 
       # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
       ./dont_create_privsep_path.patch
+
+      # CVE-2018-20685, can probably be dropped with next version bump
+      # See https://sintonen.fi/advisories/scp-client-multiple-vulnerabilities.txt
+      # for details
+      (fetchpatch {
+        name = "CVE-2018-20685.patch";
+        url = https://github.com/openssh/openssh-portable/commit/6010c0303a422a9c5fa8860c061bf7105eb7f8b2.patch;
+        sha256 = "1bzbdfww5rbr3kwlvr1hg9glxkz5xr1qg2pc3zmd5z3z5k4sx5fs";
+        # remove the CVS headers since they do not apply to this OpenSSH version
+        postFetch = ''
+          ${patchutils}/bin/filterdiff --lines=1100-1200 --clean "$out" > "$TMPDIR/postFetch"
+          mv "$TMPDIR/postFetch" "$out"
+        '';
+      })
     ]
     ++ optional withGssapiPatches (assert withKerberos; gssapiPatch);
 
