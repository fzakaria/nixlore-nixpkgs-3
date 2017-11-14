From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dirb: copy wordlists
Date: Tue, 14 Nov 2017 10:06:58 +0000
Message-ID: <31652.patch.e1eb11b22b24@nixpkgs.nixlore.dev>
In-Reply-To: <31652@nixpkgs.nixlore.dev>
References: <31652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31652/commits/e1eb11b22b24e6867c971b0136033374a7858b2a
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also overwrite the hardcoded path to common.txt wordlist
---
 pkgs/tools/networking/dirb/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/networking/dirb/default.nix b/pkgs/tools/networking/dirb/default.nix
index daad7993cfe3..29539f013ead 100644
--- a/pkgs/tools/networking/dirb/default.nix
+++ b/pkgs/tools/networking/dirb/default.nix
@@ -17,6 +17,15 @@ in stdenv.mkDerivation rec {
     export sourceRoot="dirb222"
   '';
 
+  prePatch = ''
+    sed -i "s#/usr#$out#" src/dirb.c
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/dirb/
+    cp -r wordlists/ $out/share/dirb/
+  '';
+
   buildInputs = [ automake autoconf curl ];
   preConfigure = "chmod +x configure";
 
