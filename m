From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new: python-modules/tinytag at 1.2.2
Date: Sat, 22 Jun 2019 21:08:56 +0000
Message-ID: <63661.r253108247@nixpkgs.nixlore.dev>
In-Reply-To: <63661@nixpkgs.nixlore.dev>
References: <63661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63661#pullrequestreview-253108247
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd apply these changes.
- With python packages you can take the python dependencies as arguments and you don't need `with python3Packages; [ ...]`
- The tests are included in the GitHub sources
- `with ...;` is not the best because it's unclear where attributes come from. That's why I try to reduce it's scope in meta

Some tests are still failing. If you've got time, you can figure out why. If not, just disable them again.

```diff
--- i/pkgs/development/python-modules/tinytag/default.nix                                                                                                                                                                                      
+++ w/pkgs/development/python-modules/tinytag/default.nix                                                                                                                                                                                      
@@ -1,25 +1,32 @@                                                                                                                                                                                                                              
-{ stdenv, fetchPypi, substituteAll, python3Packages }:                                                                                                                                                                                        
-                                                                                                                                                                                                                                              
-python3Packages.buildPythonPackage rec {                                                                                                                                                                                                      
-  version = "1.2.2";                                                                                                                                                                                                                          
+{ buildPythonPackage, lib, fetchFromGitHub, twine, pytest, pytestcov, coveralls, flake8, isPy3k }:                                                                                                                                                                          
+buildPythonPackage rec {                                                                                                                                                                                                                      
   pname = "tinytag";                                                                                                                                                                                                                          
+  version = "1.2.2";                                                                                                                                                                                                                          
                                                                                                                                                                                                                                               
-  src = fetchPypi {                                                                                                                                                                                                                           
-    inherit pname version;                                                                                                                                                                                                                    
-    sha256 = "sha256:0r2pazrqq9lxy3an7vvafc6whglnawx2mi8x75gnrr56a02xpr8h";                                                                                                                                                                   
+  src = fetchFromGitHub {
+    owner = "devsnd";
+    repo = pname;
+    rev = version;
+    sha256 = "1728m4dsnzkw3f5xphjkc7vmlnc2lf4px9a69jixsi924bljmw1s";
   };
  
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = [
     twine
   ];
  
-  # No tests
-  doCheck = false;
+  checkInputs = [
+    pytest pytestcov coveralls flake8
+  ];
+
+  doCheck = !isPy3k;
+  postCheck = ''
+    python runtests.py
+  '';
  
-  meta = with stdenv.lib; {
-    description = "Read music meta data and length of MP3, OGG, OPUS, MP4, M4A, FLAC, WMA and Wave files with python 2 or 3";
+  meta = {
+    description = "Read music meta data and length of MP3, OGG, OPUS, MP4, M4A, FLAC, WMA and Wave files";
     homepage = "https://github.com/devsnd/tinytag";
-    license = licenses.mit;
-    maintainers = [ maintainers.deepfire ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ deepfire ];
   };
 }
```
