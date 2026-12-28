From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/63] perlPackages.NetServer: 2.014 -> 2.018, add patches
Date: Mon, 28 Dec 2026 03:12:35 +0000
Message-ID: <608321.patch.af97f13e240c@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/af97f13e240c620c5b15f717b74735db4114ea6f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 85 ++++++++++++++++++++++++++++++--
 1 file changed, 81 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5455ad00d552..adda76adf214 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26425,12 +26425,89 @@ with self;
 
   NetServer = buildPerlPackage {
     pname = "Net-Server";
-    version = "2.014";
+    version = "2.018";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RH/RHANDOM/Net-Server-2.014.tar.gz";
-      hash = "sha256-NAa5ylpmKgB17tR/t43hMWtgHJT2Kg7jSlVE25uqNyA=";
+      url = "mirror://cpan/authors/id/B/BB/BBB/Net-Server-2.018.tar.gz";
+      hash = "sha256-TWvRrbDeYA1rRLmoYpuUP+hnALBVGGeR6jl7fPOkVrM=";
     };
-    doCheck = false; # seems to hang waiting for connections
+    patches = [
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124290-r1.patch";
+        hash = "sha256-1pSvH3zVRdNcVRhu9Q+nVD1aYhHtVHIkxttoDZ13hF0=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124291-r1.patch";
+        hash = "sha256-UEWPSXkFsMc/c9xGPd47fphrA9YqrB6TutNWd7nAVRI=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124292-r1.patch";
+        hash = "sha256-4u67votpU3E+ZREoCoQwV4O4VMrXzfRa0qZ2mlNywic=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124293-r1.patch";
+        hash = "sha256-pCO6XvTE/Bqr3KIfROW0AN2O1FjLOKw1nEP37Im6jl0=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124294-r1.patch";
+        hash = "sha256-jEUjkjnnUFoYRmvbuuNei2CeA/HPVncYmUVwlBMHxnY=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124295-r1.patch";
+        hash = "sha256-8B59PJuyo8qXrTO23GGRusE4/Pvr14V6yRTk3zSG0xg=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124296-r1.patch";
+        hash = "sha256-BJk4MKs6Ce7QprQE2c28ojVHSuM5rhmxroQhtI99gCY=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124297-r1.patch";
+        hash = "sha256-0jKhwYfw3L8rvm+PnuJG+45lAjgGxh3TtzJ5YAl8KUo=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124298-r1.patch";
+        hash = "sha256-rUEgOpszY4f3J5CoN/7IiHbxJM5TRcZRHQbRj9hkgqY=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124299-r1.patch";
+        hash = "sha256-gdF9NpgCdL8+Gn1AZy+S5drGMbWjj3ktj+aIilNzVjA=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124300-r1.patch";
+        hash = "sha256-oYO/LRC8c8Ee2uvIzS0bxs+v+wLA4D1eY1eLwfFBLoQ=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124301-r1.patch";
+        hash = "sha256-HaVZAPWL4i7UC6Y6Bi79nS8lHjfgn13VznQSaLnVToo=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124302-r1.patch";
+        hash = "sha256-5KbBX8iEw2YddHLGUQh9g02Zv1pSAJiRcZF9NTvkRzE=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124303-r1.patch";
+        hash = "sha256-aS86k+Xr3ghMSsrtHrrvA9B/yz8FSyJEHMlGHH/fMBo=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124304-r1.patch";
+        hash = "sha256-l5vRJCGHu/7mEJKDCIFGhksRgQkrtc1aaWo4CgpTtIo=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124305-r1.patch";
+        hash = "sha256-iLY6J3RSBMNuBYF7aolzfqoRPSfAjJConoT0nGV1Kkk=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-124306-r1.patch";
+        hash = "sha256-8a4LXWz31JpeUw623q7dVyjd7/+7gN8T3CrxY2oS6rk=";
+      })
+      (fetchpatch {
+        url = "https://security.metacpan.org/patches/N/Net-Server/2.018/CVE-2026-135843-r1.patch";
+        hash = "sha256-qzUxJv9Zg/B0KhPobJ8bEsABCX08XUUABRT5+U4jkdU=";
+      })
+    ];
+    # AI_ADDRCONFIG ignores the sandbox's loopback-only interfaces.
+    preCheck = ''
+      sed -i '/^use strict;/a use Socket (); BEGIN { undef &Socket::AI_ADDRCONFIG }' t/NetServerTest.pm
+    '';
     meta = {
       description = "Extensible Perl internet server";
       license = with lib.licenses; [
