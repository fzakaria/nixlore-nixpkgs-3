From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nim: split Nimble package from Nim compiler
Date: Sun, 01 Sep 2019 11:04:28 +0000
Message-ID: <67878.patch.99c24c5c7121@nixpkgs.nixlore.dev>
In-Reply-To: <67878@nixpkgs.nixlore.dev>
References: <67878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67878/commits/99c24c5c71215559b0ae67bf411be408928cd7a0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This split makes it possible to use the Nimble tools without adding the
Nim toolchain into an environment.
---
 pkgs/development/compilers/nim/default.nix    |  5 +-
 .../nim-modules/nimble/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 55 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/nim-modules/nimble/default.nix

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 4228c368e566..362f1c3b769c 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     ./koch boot  -d:release \
                  -d:useGnuReadline \
                  ${lib.optionals (stdenv.isDarwin || stdenv.isLinux) "-d:nativeStacktrace"}
-    ./koch tools -d:release
+    ./koch toolsNoNimble -d:release
 
     runHook postBuild
   '';
@@ -98,7 +98,8 @@ stdenv.mkDerivation rec {
     mv $out/nim/bin/* $out/bin/ && rmdir $out/nim/bin
     mv $out/nim/*     $out/     && rmdir $out/nim
     wrapProgram $out/bin/nim \
-      --suffix PATH : ${lib.makeBinPath [ stdenv.cc ]}
+      --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]} \
+      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ stdenv.cc.libc ]} \
 
     runHook postInstall
   '';
diff --git a/pkgs/development/nim-modules/nimble/default.nix b/pkgs/development/nim-modules/nimble/default.nix
new file mode 100644
index 000000000000..67d20721ce47
--- /dev/null
+++ b/pkgs/development/nim-modules/nimble/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchFromGitHub, makeWrapper, nim, openssl }:
+
+stdenv.mkDerivation rec {
+  pname = "nimble";
+  version = "0.10.2";
+
+  nativeBuildInputs = [ nim ];
+
+  buildInputs = [ makeWrapper openssl ];
+
+  src = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "nimble";
+    rev = "v" + version;
+    sha256 = "1l292d1z9a5wrc1i58znlpxbqvh69pr0qdv9zvhq29lr9vnkx1a2";
+  };
+
+  enableParallelBuilding = true;
+
+  NIX_LDFLAGS = [ "-lcrypto" ];
+
+  buildPhase = ''
+    runHook preBuild
+    local HOME=$TMPDIR
+    nim c -d:release --nilseqs:on -o:nimble src/nimble.nim
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    nimble test
+    runHook postCheck
+  '';
+
+  # Wrap Nimble so it may find Nim and C compilers
+  installPhase = ''
+    runHook preInstall
+    install -D nimble $out/bin/nimble
+    wrapProgram $out/bin/nimble \
+      --prefix PATH : ${stdenv.lib.makeBinPath [ nim stdenv.cc ]} \
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    inherit (nim.meta) homepage license platforms;
+    description = "Package manager for the Nim programming language";
+    maintainers = with maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c06d9aa50d4f..d076ef4acd01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8247,6 +8247,8 @@ in
   mozart = mozart-binary;
 
   nim = callPackage ../development/compilers/nim { };
+  nimble = callPackage ../development/nim-modules/nimble { };
+
   nrpl = callPackage ../development/tools/nrpl { };
 
   neko = callPackage ../development/compilers/neko { };
