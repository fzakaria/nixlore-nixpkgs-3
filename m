From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] reading the console.log it turns out python executable is not in place and that is why emconfigure didnt work
Date: Sun, 18 Mar 2018 01:31:12 +0000
Message-ID: <37291.patch.24b579195b6c@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291/commits/24b579195b6c52929b19d1e89a063294e1832da0
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 65eea9ae00eb..664dce43508d 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -9,7 +9,11 @@ with pkgs; rec {
   }).overrideDerivation
     (old: {
       nativeBuildInputs = old.nativeBuildInputs ++ [ autoreconfHook pkgconfig ];
-      buildInputs = old.buildInputs ++ [ zlib nodejs automake autoconf ];
+      buildInputs = old.buildInputs ++ [ zlib nodejs automake autoconf python ];
+      configurePhase = ''
+        HOME=$TMPDIR
+        emconfigure ./configure --prefix=$out 
+      '';
     });
   
   
@@ -19,9 +23,14 @@ with pkgs; rec {
   }).overrideDerivation
     (old: { 
       nativeBuildInputs = old.nativeBuildInputs ++ [ autoreconfHook pkgconfig ];
-      buildInputs = old.buildInputs ++ [ zlib nodejs ];
+      buildInputs = old.buildInputs ++ [ zlib nodejs python ];
       # just override it with nothing so it does not fail
       autoreconfPhase = "echo autoreconfPhase not used..."; 
+
+      configurePhase = ''
+        HOME=$TMPDIR
+        emconfigure ./configure --prefix=$out 
+      '';
       checkPhase = ''
         echo "================= testing xmllint using node ================="
         emcc -O2 -s EMULATE_FUNCTION_POINTER_CASTS=1 xmllint.o \
@@ -94,7 +103,7 @@ with pkgs; rec {
         HOME=$TMPDIR
         runHook preConfigure
 
-        emconfigure ./configure --prefix=$out 
+        ./configure --prefix=$out 
 
         runHook postConfigure
       '';
