From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raddebugger: init at v0.9.30-alpha
Date: Sat, 03 Oct 2026 18:44:43 +0000
Message-ID: <555219.c5972315843@nixpkgs.nixlore.dev>
In-Reply-To: <555219@nixpkgs.nixlore.dev>
References: <555219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555219#issuecomment-5972315843
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003184443.eSIaO87UZhiFySuu4lzzvydPWP1aO-9X1ZFMk7mvp2E@z>

Try this diff for making it generic on compiler. The gcc build really does not work well, but it does compile.
```diff
diff --git a/pkgs/by-name/ra/raddebugger/package.nix b/pkgs/by-name/ra/raddebugger/package.nix
index 38a8aa1a9db9..878a00eb993d 100644
--- a/pkgs/by-name/ra/raddebugger/package.nix
+++ b/pkgs/by-name/ra/raddebugger/package.nix
@@ -1,23 +1,31 @@
 {
   clangStdenv,
   copyDesktopItems,
   fetchFromGitHub,
   freetype,
+  gccStdenv,
   lib,
   libGL,
   libllvm,
   libx11,
   libxext,
   libxfixes,
   makeDesktopItem,
   makeWrapper,
+  raddebugger,
   zenity,
 }:
 
-clangStdenv.mkDerivation (finalAttrs: {
+let
+  stdenv = clangStdenv;
+  compiler = stdenv.cc.cc.pname;
+in
+assert compiler == "gcc" || compiler == "clang";
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "raddebugger";
   version = "0.9.29-alpha";
 
   src = fetchFromGitHub {
     owner = "EpicGames";
     repo = "raddebugger";
@@ -49,13 +57,13 @@ clangStdenv.mkDerivation (finalAttrs: {
       --replace-fail 'git_hash_full=$(git rev-parse HEAD)' 'git_hash_full="v${finalAttrs.version}"'
   '';
 
   buildPhase = ''
     runHook preBuild
 
-    ./build.sh clang release raddbg radlink radbin
+    ./build.sh '${compiler}' release raddbg radlink radbin
 
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
@@ -96,12 +104,18 @@ clangStdenv.mkDerivation (finalAttrs: {
       terminal = false;
       startupNotify = true;
       startupWMClass = "RADDBG";
     })
   ];
 
+  passthru = {
+    tests = {
+      raddebugger-gcc = raddebugger.override { clangStdenv = gccStdenv; };
+    };
+  };
+
   meta = with lib; {
     description = "A native, user-mode, multi-process, graphical debugger.";
     homepage = "https://github.com/EpicGames/raddebugger";
     license = licenses.mit;
     platforms = [ "x86_64-linux" ];
     mainProgram = "raddbg";
```
