From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nanopb: don't wrap python script
Date: Tue, 15 Dec 2026 20:43:41 +0000
Message-ID: <602947.patch.9eef74d1a1ff@nixpkgs.nixlore.dev>
In-Reply-To: <602947@nixpkgs.nixlore.dev>
References: <602947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602947/commits/9eef74d1a1ffcc3e8d4f1886fb0b5832572b26dd
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanopb/generator.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
index dfc8769e6b59..d89219fa5842 100644
--- a/pkgs/by-name/na/nanopb/generator.nix
+++ b/pkgs/by-name/na/nanopb/generator.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp ${generator-out}/bin/{protoc-gen-nanopb,nanopb_generator,nanopb_generator.py} $out/bin/
+    cp ${generator-out}/bin/{protoc-gen-nanopb,nanopb_generator} $out/bin/
     chmod +w $out/bin/*
 
     # These shims import the sibling nanopb_generator.py, which becomes a bash
@@ -40,5 +40,9 @@ stdenvNoCC.mkDerivation {
                      "from nanopb.generator.nanopb_generator import *"
 
     wrapPythonPrograms
+
+    # avoid wrapping the python script, as otherwise it becomes
+    # a shell script and breaks things when ran through python
+    cp ${generator-out}/bin/nanopb_generator.py $out/bin/
   '';
 }
