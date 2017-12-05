From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 05 Dec 2017 19:09:43 +0000
Message-ID: <24986.c349408722@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349408722
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for substitution then. I would also move some things around and add more comments:

```diff
--- a/pkgs/applications/misc/onboard/default.nix
+++ b/pkgs/applications/misc/onboard/default.nix
@@ -28,11 +28,10 @@
 
 let
   customHunspell = hunspellWithDicts [hunspellDicts.en-us];
-in
-python3.pkgs.buildPythonApplication rec {
-  name = "onboard-${version}";
   majorVersion = "1.4";
   version = "${majorVersion}.1";
+in python3.pkgs.buildPythonApplication rec {
+  name = "onboard-${version}";
   src = fetchurl {
     url = "https://launchpad.net/onboard/${majorVersion}/${version}/+download/${name}.tar.gz";
     sha256 = "01cae1ac5b1ef1ab985bd2d2d79ded6fc99ee04b1535cc1bb191e43a231a3865";
@@ -43,8 +42,14 @@
   doCheck = false;
   checkInputs = [
     python3.pkgs.nose
+    # for Onboard.SpellChecker.hunspell_cmd doctests
     customHunspell
+    # for Onboard.SpellChecker.aspell_cmd doctests
     (aspellWithDicts (dicts: with dicts; [ en ]))
+    # for Onboard.SpellChecker.hunspell doctests
+    hunspellDicts.en-us
+    hunspellDicts.es-es
+    hunspellDicts.it-it
   ];
 
   propagatedBuildInputs = [
@@ -83,6 +88,11 @@
     gnome3.dconf
   ];
 
+  patches = [
+    # Allow loading hunspell dictionaries installed in NixOS system path
+    ./use-xdg-datadirs.patch
+  ];
+
   preBuild = ''
     # Unnecessary file, has been removed upstream
     # https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-296114062
@@ -108,7 +118,6 @@
       --replace "/usr/bin/yelp" "${yelp}/bin/yelp"
 
     substituteInPlace  ./Onboard/SpellChecker.py \
-      --replace "/usr/share/hunspell" hunspell \
       --replace "/usr/lib" "$out/lib"
 
     substituteInPlace  ./data/org.onboard.Onboard.service  \
```
