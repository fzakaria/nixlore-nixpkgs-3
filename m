From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.folium: 0.8.3 -> 0.9.0
Date: Wed, 22 May 2019 18:11:35 +0000
Message-ID: <61901.r240795797@nixpkgs.nixlore.dev>
In-Reply-To: <61901@nixpkgs.nixlore.dev>
References: <61901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61901#pullrequestreview-240795797
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

0.9.0 Changelog
This version drops support for Python 2.7. (#1100, #1104, #1111)
Python 3.5+ is required.
...
```suggestion
diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
index bb3bea12623..c1f65017dff 100644
--- a/pkgs/development/python-modules/folium/default.nix
+++ b/pkgs/development/python-modules/folium/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchPypi
 , pytest
 , numpy
@@ -26,6 +27,7 @@ buildPythonPackage rec {

   # No tests in archive
   doCheck = false;
+  disabled = pythonOlder "3.5";

   checkPhase = ''
     py.test

```
