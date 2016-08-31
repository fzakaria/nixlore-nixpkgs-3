From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbpfan: include buffer overflow patch
Date: Wed, 31 Aug 2016 11:37:44 +0000
Message-ID: <18154.patch.bbafdefd86c7@nixpkgs.nixlore.dev>
In-Reply-To: <18154@nixpkgs.nixlore.dev>
References: <18154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18154/commits/bbafdefd86c7d534c49529d057d5183c3981b0a6
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mbpfan/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/mbpfan/default.nix b/pkgs/os-specific/linux/mbpfan/default.nix
index 54de1e1108c2..4866c3d81327 100644
--- a/pkgs/os-specific/linux/mbpfan/default.nix
+++ b/pkgs/os-specific/linux/mbpfan/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, gnugrep, kmod }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, gnugrep, kmod }:
 
 stdenv.mkDerivation rec {
   name = "mbpfan-${version}";
@@ -9,7 +9,12 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "0issn5233h2nclrmh2jzyy5y0dyyd57f1ia7gvs3bys95glcm2s5";
   };
-  patches = [ ./fixes.patch ];
+  patches = [
+    ./fixes.patch
+    (fetchpatch { # buffer overflow fix https://github.com/dgraziotin/mbpfan/issues/72
+                  url = https://github.com/dgraziotin/mbpfan/commit/f2736c8ab93cafffc25b86bcc6c33e6cbd537243.patch;
+                  sha256 = "10sldc69c91qk3hq0f6r3gxay38l2iw93nl85qh94mwpb8hy92yj"; })
+  ];
   postPatch = ''
     substituteInPlace src/main.c \
       --replace '@GREP@' '${gnugrep}/bin/grep' \
