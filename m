From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Sun, 10 Feb 2019 22:30:19 +0000
Message-ID: <55534.rc255359384@nixpkgs.nixlore.dev>
In-Reply-To: <55534.rc255356387@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev> <55534.rc255356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#discussion_r255359384
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, dateutil, future, requests, beautifulsoup4 }:

> I think I understand that pypi packages are configurable, and that this package can be installed "with twitter functionality", right? How would this be done "the right way for python packages" in Nixpkgs?

Pretty simply actually

```diff
diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
index 0271b50e405..30ebdd67007 100644
--- a/pkgs/development/python-modules/mailman-rss/default.nix
+++ b/pkgs/development/python-modules/mailman-rss/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonApplication, fetchPypi
-, dateutil, future, requests, beautifulsoup4 }:
+, dateutil, future, requests, beautifulsoup4, withTwitter ? false, twitter  }:
 
 buildPythonApplication rec {
   pname = "mailman-rss";
@@ -10,7 +10,7 @@ buildPythonApplication rec {
     sha256 = "1brrik70jyagxa9l0cfmlxvqpilwj1q655bphxnvjxyganxf4c00";
   };
 
-  propagatedBuildInputs = [ dateutil future requests beautifulsoup4 ];
+  propagatedBuildInputs = [ dateutil future requests beautifulsoup4 ] ++ stdenv.lib.optional withTwitter twitter;
 
   doCheck = false;
 
```
