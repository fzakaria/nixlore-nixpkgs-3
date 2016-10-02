From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EditorConfig: init at 0.12.0
Date: Sun, 02 Oct 2016 20:39:47 +0000
Message-ID: <19163.c250994370@nixpkgs.nixlore.dev>
In-Reply-To: <19163@nixpkgs.nixlore.dev>
References: <19163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19163#issuecomment-250994370
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the following enables test for this package:

``` patch
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b1f890..60c856f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6182,13 +6182,23 @@ in modules // {
   };

   EditorConfig = buildPythonPackage rec {
-    name = "EditorConfig-0.12.0";
+    name = "EditorConfig-${version}";
+    version = "0.12.0";

-    src = pkgs.fetchurl {
-      url = "mirror://pypi/E/EditorConfig/${name}.tar.gz";
-      sha256 = "1ah5hnrjw8r3pq586rh1w1ykqpb2dwzhhjc04d0n95fza1a3k9zd";
+    # fetchgit used to ensure test submodule is available
+    src = pkgs.fetchgit {
+      url = "https://github.com/editorconfig/editorconfig-core-py";
+      rev = "refs/tags/v${version}";
+      sha256 = "0svk7id7ncygj2rnxhm7602xizljyidk4xgrl6i0xgq3829cz4bl";
     };

+    buildInputs = [ pkgs.cmake ];
+    checkPhase = ''
+      cmake .
+      # utf_8_char fails with python3
+      ctest -E "utf_8_char" .
+    '';
+
     meta = {
       homepage = "http://editorconfig.org";
       description = "EditorConfig File Locator and Interpreter for Python";

```
