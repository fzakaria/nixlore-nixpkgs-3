From: "EKHH" <90589480+ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki{,-bin}: 26.09.4 -> 26.11
Date: Tue, 22 Dec 2026 23:37:46 +0000
Message-ID: <606207.patch.71b5366df1c6@nixpkgs.nixlore.dev>
In-Reply-To: <606207@nixpkgs.nixlore.dev>
References: <606207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606207/commits/71b5366df1c639f47c732b2d2905218b921df409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security update to mitigate GHSA-3rcg-pf7w-gcx9. Closes #597462.

(cherry picked from commit 1bd807fb6f47219f2e94b6a3388919467b8b93a4)
---
 pkgs/by-name/an/anki-bin/package.nix | 10 +++++-----
 pkgs/by-name/an/anki/package.nix     | 12 ++++++------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/an/anki-bin/package.nix b/pkgs/by-name/an/anki-bin/package.nix
index 1b8caf6849ee..53ba711bc9a0 100644
--- a/pkgs/by-name/an/anki-bin/package.nix
+++ b/pkgs/by-name/an/anki-bin/package.nix
@@ -15,26 +15,26 @@
 let
   pname = "anki-bin";
   # Update hashes for both Linux and Darwin!
-  version = "26.09.4";
+  version = "26.11";
 
   sources = {
     linux-aarch64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-linux-aarch64.tar.zst";
-      hash = "sha256-lWyI2MIk3nV9kPvgiAqSuC0JZ31AAlvCXxkMHoxn51s=";
+      hash = "sha256-7oU7gt2fYclgSXWeUNHbokYa84rY9Q16JIi5hafxqeM=";
     };
     linux-x86_64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-linux-x86_64.tar.zst";
-      hash = "sha256-H0pr3/z7/HXcXvYyqg5EuHvfdhVnnUC+i7jbRO/Abpo=";
+      hash = "sha256-69+pTH+JPDxFrZod5nBhNQo2T1baPahDQGy2XNmBNEk=";
     };
 
     # For some reason anki distributes completely separate dmg-files for the aarch64 version and the x86_64 version
     darwin-x86_64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-mac-intel.dmg";
-      hash = "sha256-ox1nPDmFHw9us/pT8lcM0GGCtALUFODVcW+ri5YpYVk=";
+      hash = "sha256-7qhMQNTGBn/Owpgw1F8slSSyIU5SDJgplMXh55sI5VM=";
     };
     darwin-aarch64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-mac-apple.dmg";
-      hash = "sha256-UnuWi4jVTLAwjR3noe4ZMQmGNUbhy2Lc0Ba9k72BZoQ=";
+      hash = "sha256-lhsgeQ8m8fgr0z+4JQBx3Z7Utxi78RCkXHFjopls3aA=";
     };
   };
 
diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index d03570159be5..7630dab4bd08 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -43,12 +43,12 @@ let
   python = python3;
 
   pname = "anki";
-  version = "26.09.4";
-  rev = "29bb700b951e3f0c0cb69b77c0180fc1fe33e6ba";
+  version = "26.11";
+  rev = "3bd448040c3dd432134fa2e0284dd9a703b0b726";
 
-  srcHash = "sha256-T2bDhOHnP2cZQdzZqXvuCK+LwNzWAZsBZcHxVWNvlXU=";
-  cargoHash = "sha256-WWulJOXZU7xxeVgznN1vrELjz7SK+c3nVKMPpOuyRXc=";
-  yarnHash = "sha256-jjTN/jd9UgNefkFtIZ9RT9oGyxNlAO3WlMNHzjnlOCM=";
+  srcHash = "sha256-/nrmg2OnK1s8mfgACNya6gLstO3uzvS0N54bX2abcJQ=";
+  cargoHash = "sha256-EHBHyXHg9dFbXGvjHr3MWTRFtrG4m+S0f2tW8Itd7kg=";
+  yarnHash = "sha256-M+Jb1S1UcmJKJ6Df296ghTconMbetLIQ9yfgKs5HAqE=";
   pythonDeps =
     with python.pkgs;
     [
@@ -319,7 +319,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       export PYTHONPATH=$PYTHONPATH:$PWD/out/pyenv/${python.sitePackages}
       ANKI_TEST_MODE=1 PYTHONPATH=$PYTHONPATH:$PWD/out/pylib \
         pytest -p no:cacheprovider pylib/tests -k ${disabledTestsString}
-      ANKI_TEST_MODE=1 PYTHONPATH=$PYTHONPATH:$PWD/out/pylib:$PWD/pylib:$PWD/out/qt \
+      ANKI_TEST_MODE=1 PYTHONPATH=$PYTHONPATH:$PWD/out/pylib:$PWD/qt:$PWD/out/qt \
         pytest -p no:cacheprovider qt/tests -k ${disabledTestsString} --ignore qt/tests/test_installer.py
       runHook postCheck
     '';
