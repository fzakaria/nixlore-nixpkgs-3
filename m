From: "ryan4729" <ryan4729@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] protobuf3: clean up cross compile
Date: Mon, 15 Oct 2018 07:45:03 +0000
Message-ID: <48450.patch.1f9188b708da@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450/commits/1f9188b708da7d2ea973a840ac086e6542ed0d2a
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.1.nix   |  3 +-
 pkgs/development/libraries/protobuf/3.4.nix   |  3 +-
 pkgs/development/libraries/protobuf/3.5.nix   |  3 +-
 pkgs/development/libraries/protobuf/3.6.nix   |  3 +-
 .../libraries/protobuf/generic-v3.nix         | 14 ++++++----
 pkgs/top-level/all-packages.nix               | 28 +++----------------
 6 files changed, 16 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/3.1.nix b/pkgs/development/libraries/protobuf/3.1.nix
index 79e3711ff104..91ef87512c84 100644
--- a/pkgs/development/libraries/protobuf/3.1.nix
+++ b/pkgs/development/libraries/protobuf/3.1.nix
@@ -1,7 +1,6 @@
-{ callPackage, useExternalProtoc, buildProtobuf, ... }:
+{ callPackage, ... }:
 
 callPackage ./generic-v3.nix {
   version = "3.1.0";
   sha256 = "0qlvpsmqgh9nw0k4zrxlxf75pafi3p0ahz99v6761b903y8qyv4i";
-  inherit useExternalProtoc buildProtobuf;
 }
diff --git a/pkgs/development/libraries/protobuf/3.4.nix b/pkgs/development/libraries/protobuf/3.4.nix
index a80517250f5d..5a9034a56a80 100644
--- a/pkgs/development/libraries/protobuf/3.4.nix
+++ b/pkgs/development/libraries/protobuf/3.4.nix
@@ -1,7 +1,6 @@
-{ callPackage, lib, useExternalProtoc, buildProtobuf, ... }:
+{ callPackage, lib, ... }:
 
 lib.overrideDerivation (callPackage ./generic-v3.nix {
   version = "3.4.1";
   sha256 = "1lzxmbqlnmi34kymnf399azv86gmdbrf71xiad6wc24bzpkzqybb";
-  inherit useExternalProtoc buildProtobuf;
 }) (attrs: { NIX_CFLAGS_COMPILE = "-Wno-error"; })
diff --git a/pkgs/development/libraries/protobuf/3.5.nix b/pkgs/development/libraries/protobuf/3.5.nix
index 8558e60a5e86..db9cb6f0371b 100644
--- a/pkgs/development/libraries/protobuf/3.5.nix
+++ b/pkgs/development/libraries/protobuf/3.5.nix
@@ -1,7 +1,6 @@
-{ callPackage, lib, useExternalProtoc, buildProtobuf, ... }:
+{ callPackage, lib, ... }:
 
 lib.overrideDerivation (callPackage ./generic-v3.nix {
   version = "3.5.1.1";
   sha256 = "1h4xydr5j2zg1888ncn8a1jvqq8fgpgckrmjg6lqzy9jpkvqvfdk";
-  inherit useExternalProtoc buildProtobuf;
 }) (attrs: { NIX_CFLAGS_COMPILE = "-Wno-error"; })
diff --git a/pkgs/development/libraries/protobuf/3.6.nix b/pkgs/development/libraries/protobuf/3.6.nix
index a3fac7eb0641..0009209d9cef 100644
--- a/pkgs/development/libraries/protobuf/3.6.nix
+++ b/pkgs/development/libraries/protobuf/3.6.nix
@@ -1,7 +1,6 @@
-{ callPackage, useExternalProtoc, buildProtobuf, ... }:
+{ callPackage, ... }:
 
 callPackage ./generic-v3.nix {
   version = "3.6.1";
   sha256 = "1bg40miylzpy2wgbd7l7zjgmk43l12q38fq0zkn0vzy1lsj457sq";
-  inherit useExternalProtoc buildProtobuf;
 }
diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
index 3db4571d8bad..43e5e5d799d1 100644
--- a/pkgs/development/libraries/protobuf/generic-v3.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3.nix
@@ -1,13 +1,12 @@
 { stdenv
 , fetchFromGitHub
 , autoreconfHook, zlib, gmock, which, buildPackages
-, useExternalProtoc
-, buildProtobuf ? null
 , version, sha256
 , ...
 }:
 
-stdenv.mkDerivation rec {
+let
+mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation rec {
   name = "protobuf-${version}";
 
   # make sure you test also -A pythonPackages.protobuf
@@ -31,10 +30,10 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ autoreconfHook buildPackages.which buildPackages.stdenv.cc ]
-                      ++ stdenv.lib.optional useExternalProtoc [ buildProtobuf ];
+                      ++ (if buildProtobuf == null then [] else [ buildProtobuf ]);
 
   buildInputs = [ zlib ];
-  configureFlags = stdenv.lib.optional useExternalProtoc [ "--with-protoc=${buildProtobuf}/bin/protoc" ];
+  configureFlags = if buildProtobuf == null then [] else [ "--with-protoc=${buildProtobuf}/bin/protoc" ];
 
   enableParallelBuilding = true;
 
@@ -59,4 +58,7 @@ stdenv.mkDerivation rec {
   };
 
   passthru.version = version;
-}
+};
+in mkProtobufDerivation(if (stdenv.buildPlatform != stdenv.hostPlatform)
+                        then (mkProtobufDerivation null buildPackages.stdenv)
+                        else null) stdenv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65e11ac65325..124c9f36e532 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11726,30 +11726,10 @@ with pkgs;
 
   protobuf = protobuf3_6;
 
-  protobuf3_6 = callPackage ../development/libraries/protobuf/3.6.nix {
-    useExternalProtoc = (stdenv.hostPlatform != stdenv.buildPlatform);
-    buildProtobuf = if (stdenv.hostPlatform != stdenv.buildPlatform)
-                    then buildPackages.protobuf3_6
-                    else null;
-  };
-  protobuf3_5 = callPackage ../development/libraries/protobuf/3.5.nix {
-    useExternalProtoc = (stdenv.hostPlatform != stdenv.buildPlatform);
-    buildProtobuf = if (stdenv.hostPlatform != stdenv.buildPlatform)
-                    then buildPackages.protobuf3_5
-                    else null;
-  };
-  protobuf3_4 = callPackage ../development/libraries/protobuf/3.4.nix {
-    useExternalProtoc = (stdenv.hostPlatform != stdenv.buildPlatform);
-    buildProtobuf = if (stdenv.hostPlatform != stdenv.buildPlatform)
-                    then buildPackages.protobuf3_4
-                    else null;
-  };
-  protobuf3_1 = callPackage ../development/libraries/protobuf/3.1.nix {
-    useExternalProtoc = (stdenv.hostPlatform != stdenv.buildPlatform);
-    buildProtobuf = if (stdenv.hostPlatform != stdenv.buildPlatform)
-                    then buildPackages.protobuf3_1
-                    else null;
-  };
+  protobuf3_6 = callPackage ../development/libraries/protobuf/3.6.nix { };
+  protobuf3_5 = callPackage ../development/libraries/protobuf/3.5.nix { };
+  protobuf3_4 = callPackage ../development/libraries/protobuf/3.4.nix { };
+  protobuf3_1 = callPackage ../development/libraries/protobuf/3.1.nix { };
   protobuf2_5 = callPackage ../development/libraries/protobuf/2.5.nix { };
 
   protobufc = callPackage ../development/libraries/protobufc/1.3.nix { };
