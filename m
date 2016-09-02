From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlmirror: move README.md to better place
Date: Fri, 02 Sep 2016 18:49:32 +0000
Message-ID: <18226.patch.b766e26aac43@nixpkgs.nixlore.dev>
In-Reply-To: <18226@nixpkgs.nixlore.dev>
References: <18226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18226/commits/b766e26aac4361245c0829848569f23afcccdff6
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 0a1f46398418..633b4f8a211b 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -61,7 +61,7 @@ with pkgs; rec {
     
     installPhase = ''
       mkdir -p $out/share
-      mkdir -p $doc
+      mkdir -p $doc/share/${name}
       
       cp Demo* $out/share
       cp -R codemirror-5.12 $out/share
@@ -72,7 +72,7 @@ with pkgs; rec {
       cp *.html $out/share
       cp *.json $out/share
       cp *.rng $out/share
-      cp README.md $doc/
+      cp README.md $doc/share/${name}
     '';
     
     postInstall = ''
