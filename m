From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:13 +0000
Message-ID: <8881.patch.dccb816e22bf@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/dccb816e22bfd60c90897177e3669c8cd9ac6b03
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pinta/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index 6958c94f7e18..a869d1f9e874 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     mkdir -p $out/lib/pinta $out/bin
     cp bin/*.{dll,exe} $out/lib/pinta
     cat > $out/bin/pinta << EOF
-    #!/bin/sh
+    #! ${stdenv.shell}
     export MONO_GAC_PREFIX=${gtksharp}:\$MONO_GAC_PREFIX
     export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:${gtksharp}/lib:${gtksharp.gtk}/lib:${mono}/lib
     exec ${mono}/bin/mono $out/lib/pinta/Pinta.exe
