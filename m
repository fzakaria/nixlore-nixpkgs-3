From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] TODO win-signed-gplpv-drivers
Date: Thu, 14 May 2020 18:56:19 +0000
Message-ID: <87837.patch.57eaac049b19@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837/commits/57eaac049b19fea7fc2a8e1bd25fb541c461f7a7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../driver/win-signed-gplpv-drivers/default.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix b/pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix
index c4684a20914f..f19816503289 100644
--- a/pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix
+++ b/pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, p7zip }:
+{ stdenv, fetchurl, msitools }:
 
 let
   src_x86 = fetchurl {
@@ -20,9 +20,9 @@ stdenv.mkDerivation  {
 
   buildPhase = ''
     mkdir -p x86
-    (cd x86; ${p7zip}/bin/7z e ${src_x86})
+    (cd x86; ${msitools}/bin/msiextract ${src_x86})
     mkdir -p amd64
-    (cd amd64; ${p7zip}/bin/7z e ${src_amd64})
+    (cd amd64; ${msitools}/bin/msiextract ${src_amd64})
     '';
 
   installPhase = ''
