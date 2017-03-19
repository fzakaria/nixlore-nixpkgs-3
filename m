From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpvc: simplify build
Date: Sun, 19 Mar 2017 01:17:16 +0000
Message-ID: <24037.patch.9b6979f18836@nixpkgs.nixlore.dev>
In-Reply-To: <24037@nixpkgs.nixlore.dev>
References: <24037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24037/commits/9b6979f18836d535dd9e607608629cd127139172
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mpvc/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/mpvc/default.nix b/pkgs/applications/misc/mpvc/default.nix
index b72d1adb4914..95c86bb22f82 100644
--- a/pkgs/applications/misc/mpvc/default.nix
+++ b/pkgs/applications/misc/mpvc/default.nix
@@ -10,23 +10,14 @@ stdenv.mkDerivation rec {
     sha256 = "0qiyvb3ck1wyd3izajwvlq4bwgsbq7x8ya3fgi5i0g2qr39a1qml";
   };
 
-  installPhase = ''
-    make PREFIX=$out install
-  '';
-
-  # defaults to make install.
-  buildPhase = ''
-    make PREFIX=$out
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
+  installFlags = [ "PREFIX=$(out)" ];
 
   postInstall = ''
-    makeWrapper ${socat}/bin/socat $out/bin/socat \
-      --prefix PATH : "$out/bin"
-    wrapProgram $out/bin/mpvc
+    wrapProgram $out/bin/mpvc --prefix PATH : "${socat}/bin/"
   '';
 
   buildInputs = [ socat makeWrapper ];
-  outputs = [ "out" ];
 
   meta = {
     description = "A mpc-like control interface for mpv";
