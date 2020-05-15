From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg22: reproducible build
Date: Fri, 15 May 2020 20:33:55 +0000
Message-ID: <87908.patch.ecb6edb9b68b@nixpkgs.nixlore.dev>
In-Reply-To: <87908@nixpkgs.nixlore.dev>
References: <87908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87908/commits/ecb6edb9b68ba2b8eece0862c1c0b3839e48e17c
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just touch to keep timestamp from upstream instead of forcing it to
$SOURCE_DATE_EPOCH
---
 pkgs/tools/security/gnupg/22.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 8220dafb1d23..063a07cd3d8e 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -53,8 +53,10 @@ stdenv.mkDerivation rec {
     "--with-npth-prefix=${npth}"
   ] ++ optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentryBinaryPath}";
 
+  # ensure doc/defsincdate is more recent than anything we touched until now, especially in postPatch
+  # otherwise these modification times might leak into the generated documentation
   preBuild = ''
-    echo $SOURCE_DATE_EPOCH > doc/defsincdate
+    touch doc/defsincdate
   '';
 
   postInstall = if enableMinimal
