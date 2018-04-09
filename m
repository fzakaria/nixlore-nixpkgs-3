From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipenv: 10.1.2 -> 11.9.0
Date: Mon, 09 Apr 2018 17:09:31 +0000
Message-ID: <38655.patch.b01880543772@nixpkgs.nixlore.dev>
In-Reply-To: <38655@nixpkgs.nixlore.dev>
References: <38655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38655/commits/b018805437725e21273b32eeb12800d62da4af7b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also avoid propagating python libraries to keep nix-shell environments
clean.
---
 pkgs/development/tools/pipenv/default.nix | 30 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index c5c406ef36c0..de261d929008 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -1,12 +1,17 @@
 { stdenv, python3Packages, pew }:
-with python3Packages; buildPythonApplication rec {
-    name = "${pname}-${version}";
+
+with python3Packages;
+let
+  version = "11.9.0";
+
+  unwrapped = buildPythonApplication rec {
+    name = "${pname}-unwrapped-${version}";
     pname = "pipenv";
-    version = "10.1.2";
+    inherit version;
 
     src = fetchPypi {
       inherit pname version;
-      sha256 = "ce6dbb305fb1f262dba0dcb50c06591e4d146f7bfe079cc9f0ce3f89c7516ae9";
+      sha256 = "0s291ayiszqg4ia0fiya2g3ra6m6bf7mrds1c4dscz71azxm4g3v";
     };
 
     LC_ALL = "en_US.UTF-8";
@@ -21,4 +26,19 @@ with python3Packages; buildPythonApplication rec {
       platforms = platforms.all;
       maintainers = with maintainers; [ berdario ];
     };
-  }
+  };
+in stdenv.mkDerivation {
+  name = "pipenv-${version}";
+  unpackPhase = ":";
+  # avoid propagating python packages to avoid polluting nix-shell environments.
+  # Python version might be different. Python packages might be unwanted.
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    ln -s ${unwrapped}/bin $out/bin
+    runHook postInstall
+  '';
+  passthru = {
+    inherit unwrapped;
+  };
+}
