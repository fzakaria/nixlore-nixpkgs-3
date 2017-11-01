From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Wed, 01 Nov 2017 10:40:37 +0000
Message-ID: <31080.c341070808@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341070808
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fix is to remove offending .pyc file. It also does some magic related to `backports` namespace
```
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0be1ff17ee..b584c90316 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -80,6 +80,19 @@ let
         else throw "Unsupported kind ${kind}");
     in fetcher (builtins.removeAttrs attrs ["format"]) );

+  backportsCommon = ''
+    ## See "absolutely essential rule" in https://pypi.python.org/pypi/backports
+    cat > "$(find $out -regex ".*backports/__init__.py")" <<EOF
+    # A Python "namespace package" http://www.python.org/dev/peps/pep-0382/
+    # This always goes inside of a namespace package's __init__.py
+
+    from pkgutil import extend_path
+    __path__ = extend_path(__path__, __name__)
+    EOF
+    ## .pyc collision fix
+    find $out -regex ".*backports/__init__.pyc" -delete
+  '';
+
 in {

   inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication;
@@ -1116,6 +1129,8 @@ in {
       sha256 = "713e7a8228ae80341c70586d1cc0a8caa5207346927e23d09dcbcaf18eadec80";
     };

+    postFixup = backportsCommon;
+
     meta = {
       description = "A backport of the get_terminal_size function from Python 3.3’s shutil.";
       homepage = https://github.com/chrippa/backports.shutil_get_terminal_size;
```
But still would be great of generic stripping is implemented. Also, `ignoreCollisions = true` is still another pragmatic solution.
