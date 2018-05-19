From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] pygments: add pillow dependency
Date: Sat, 19 May 2018 08:31:15 +0000
Message-ID: <40760.patch.7ffa78737587@nixpkgs.nixlore.dev>
In-Reply-To: <40760@nixpkgs.nixlore.dev>
References: <40760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40760/commits/7ffa78737587dc2227db91701e7589f7ae4f2cba
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without pillow, pygmentize fails to create a picture give a source
file with the error:

```
*** Error while highlighting:
PilNotAvailable: Python Imaging Library is required for this formatter
   (file "/nix/store/rd48ryf5yw14c0f4wa30m079lyvxjd4m-python2.7-Pygments-2.2.0/lib/python2.7/site-packages/pygments/formatters/img.py", line 336, in __init__)
*** If this is a bug you want to report, please rerun with -v.
```

The only remaining issue is that the default font may not be installed
on your system, but you can give it a different font via:

```
pygmentize -Ofont_name="Source Sans Pro" -o file.png file.yml
```
---
 pkgs/development/python-modules/Pygments/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/Pygments/default.nix b/pkgs/development/python-modules/Pygments/default.nix
index 8ab846986f06..e24dbf7d1ef6 100644
--- a/pkgs/development/python-modules/Pygments/default.nix
+++ b/pkgs/development/python-modules/Pygments/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , docutils
+, pillow
 }:
 
 buildPythonPackage rec {
@@ -14,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "1k78qdvir1yb1c634nkv6rbga8wv4289xarghmsbbvzhvr311bnv";
   };
 
-  propagatedBuildInputs = [ docutils ];
+  propagatedBuildInputs = [ docutils pillow ];
 
   # Circular dependency with sphinx
   doCheck = false;
