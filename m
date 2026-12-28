From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherlock: fix Python metadata check by matching pname to sherlock-project
Date: Mon, 28 Dec 2026 12:53:19 +0000
Message-ID: <608465.patch.7f80c6979b9f@nixpkgs.nixlore.dev>
In-Reply-To: <608465@nixpkgs.nixlore.dev>
References: <608465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608465/commits/7f80c6979b9fbb8feb8fff278125422fafe3e873
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sherlock/package.nix | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index 96dbfcacfe91..b768926bf097 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -1,12 +1,11 @@
 {
   lib,
   fetchFromGitHub,
-  makeWrapper,
   python3,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "sherlock";
+  pname = "sherlock-project";
   version = "0.16.2";
   pyproject = true;
 
@@ -29,8 +28,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace-fail "__version__     = get_version()" "__version__ = \"${finalAttrs.version}\""
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
-
   dependencies = with python3.pkgs; [
     certifi
     colorama
@@ -52,22 +49,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "pandas"
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share
-    cp -R ./sherlock_project $out/share
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper ${python3.interpreter} $out/bin/sherlock \
-      --add-flags "-m" \
-      --add-flags "sherlock_project" \
-      --prefix PYTHONPATH : "$PYTHONPATH:$out/share"
-  '';
-
   nativeCheckInputs = with python3.pkgs; [
     rstr
     pytestCheckHook
