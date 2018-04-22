From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: init at 0.10.0
Date: Sun, 22 Apr 2018 22:36:49 +0000
Message-ID: <39338.c383417869@nixpkgs.nixlore.dev>
In-Reply-To: <39338@nixpkgs.nixlore.dev>
References: <39338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39338#issuecomment-383417869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following will enable tests:

```diff
diff --git a/pkgs/applications/misc/coursera-dl/default.nix b/pkgs/applications/misc/coursera-dl/default.nix
index 1f5d7107aa4..419d91c5709 100644
--- a/pkgs/applications/misc/coursera-dl/default.nix
+++ b/pkgs/applications/misc/coursera-dl/default.nix
@@ -1,8 +1,7 @@
-{ stdenv, fetchFromGitHub, fetchurl, pandoc, python2 }:
+{ stdenv, fetchFromGitHub, fetchurl, pandoc, python3, glibcLocales }:
 let
-  pythonPackages = python2.pkgs;
-
+  pythonPackages = python3.pkgs;
 in pythonPackages.buildPythonApplication rec {
   name = "coursera-dl-${version}";
   version = "0.10.0";
@@ -14,10 +13,23 @@ in pythonPackages.buildPythonApplication rec {
     sha256 = "0m3f6ly8c3mkb8yy2y398afswqgy17rz159s1054wzxpb4f85zlb";
   };
-  buildInputs = with pythonPackages; [ beautifulsoup4 ConfigArgParse keyring mock pandoc pytest requests urllib3 ];
+  nativeBuildInputs = with pythonPackages; [ pandoc ];
+
+  buildInputs = [ glibcLocales ];
   propagatedBuildInputs = with pythonPackages; [ beautifulsoup4 ConfigArgParse keyring pyasn1 requests six urllib3 ];
+  checkInputs = with pythonPackages; [ pytest mock ];
+
+  preConfigure = ''
+    export LC_ALL=en_US.utf-8
+  '';
+
+  checkPhase = ''
+    # requires dbus service
+    py.test -k 'not test_get_credentials_with_keyring' .
+  '';
+
   meta = with stdenv.lib; {
     description = "CLI for downloading Coursera.org videos and naming them";
     homepage = https://github.com/coursera-dl/coursera-dl;
```
