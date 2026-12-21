From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] sabnzbd: 5.1.3 -> 5.2.0
Date: Mon, 21 Dec 2026 19:37:11 +0000
Message-ID: <605668.patch.afe3c6aa19e8@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668/commits/afe3c6aa19e87d7d5c4b2b785e7c926f7e8dc6bb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193711.-I1V2_b5-xR-quCa8B5dYtsKyRLS62TwABiPcSek7xc@z>

https://github.com/sabnzbd/sabnzbd/releases/tag/5.2.0

SABnzbd now serves the UI with Starlette and Uvicorn and handles PAR2
repair in SABCTools. Switch to 7zz because upstream relies on the new
-spd flag that is not supported by p7zip.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/sa/sabnzbd/package.nix | 38 +++++++++--------------------
 1 file changed, 12 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 4f3d55d93fab..6e889dea8bc4 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -5,85 +5,71 @@
   fetchFromGitHub,
   fetchPypi,
   python3,
-  par2cmdline-turbo,
   unzip,
   unrar,
-  p7zip,
+  _7zz,
   util-linux,
   makeWrapper,
   nixosTests,
 }:
 
 let
-  sabctoolsVersion = "9.6.3";
-  sabctoolsHash = "sha256-+qzSDV7JER45yBMmyh5Jor4rJLlcE8KPguPnrBmMkSk=";
+  sabctoolsVersion = "10.5.0";
+  sabctoolsHash = "sha256-9j0+kY8Quz+4A+e4naw+Srh+KNbVGid4hrCov8M/msE=";
 
   pythonEnv = python3.withPackages (
     ps: with ps; [
       apprise
       babelfish
       cffi
-      chardet
-      cheroot
-      cherrypy
       configobj
       cryptography
       ct3
       feedparser
       guessit
       hachoir
-      jaraco-classes
-      jaraco-collections
-      jaraco-context
-      jaraco-functools
-      jaraco-text
+      httptools
+      itsdangerous
       more-itertools
       notify2
-      orjson
-      portend
       puremagic
       pycparser
       pysocks
       python-dateutil
-      pytz
+      python-multipart
       rarfile
       rebulk
       # sabnzbd requires a specific version of sabctools
-      (sabctools.overridePythonAttrs (old: {
+      (sabctools.overridePythonAttrs (_: {
         version = sabctoolsVersion;
         src = fetchPypi {
           pname = "sabctools";
           version = sabctoolsVersion;
           hash = sabctoolsHash;
         };
-        # sabctools switched to scikit-build-core in 9.7.0
-        build-system = [ setuptools ];
       }))
-      sabyenc3
-      sgmllib3k
       six
-      tempora
-      zc-lockfile
+      starlette
+      uvicorn
     ]
   );
   path = lib.makeBinPath [
     coreutils
-    par2cmdline-turbo
     unrar
     unzip
-    p7zip
+    _7zz
     util-linux
   ];
 in
 stdenv.mkDerivation rec {
-  version = "5.1.3";
+  version = "5.2.0";
   pname = "sabnzbd";
 
   src = fetchFromGitHub {
     owner = "sabnzbd";
     repo = "sabnzbd";
     rev = version;
-    hash = "sha256-Ya7AagLwupKmkeOWPbsQB/lWyl/7egTGbcxXqM5yY54=";
+    hash = "sha256-sxVKMXoNXziylItl9kJ5aTveZbe6LjFs/62Y4N1ZEtY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
