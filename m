From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-i3ipc: fixes requested in PR review
Date: Sat, 25 Nov 2017 16:14:04 +0000
Message-ID: <32030.patch.cf2c587ddb4b@nixpkgs.nixlore.dev>
In-Reply-To: <32030@nixpkgs.nixlore.dev>
References: <32030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32030/commits/cf2c587ddb4b5ffeca61c92334e4b6c009714b03
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                              |  1 +
 .../development/python-modules/i3ipc/default.nix | 16 +++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 816e00773b26..f28b272dc3af 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -283,6 +283,7 @@
   iblech = "Ingo Blechschmidt <iblech@speicherleck.de>";
   igsha = "Igor Sharonov <igor.sharonov@gmail.com>";
   ikervagyok = "Balázs Lengyel <ikervagyok@gmail.com>";
+  ilya-kolpakov = "Ilya Kolpakov <ilya.kolpakov@gmail.com>";
   infinisil = "Silvan Mosberger <infinisil@icloud.com>";
   ironpinguin = "Michele Catalano <michele@catalano.de>";
   ivan-tkatchev = "Ivan Tkatchev <tkatchev@gmail.com>";
diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index 16719b12ff37..fd3c6195710f 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -1,21 +1,26 @@
-{ pkgs, buildPythonPackage, enum-compat }:
+{ lib, fetchFromGitHub, buildPythonPackage, enum-compat }:
 
 let
   version = "1.3.0";
   sha256 = "1rw9mq18np6bf8xp8vvc21bi5q8xjmj8dck2vsa1hy8bk434259m";
 
 in buildPythonPackage rec {
-  name = "i3ipc-${version}";
+  pname = "i3ipc";
   inherit version;
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "acrisci";
     repo = "i3ipc-python";
     rev = "refs/tags/v${version}";
     inherit sha256;
-    fetchSubmodules = true; # because a tag is used
+    fetchSubmodules = true; # Fetching by tag does not work otherwise
   };
 
+  # Current version does not have tests specified in setup.py.
+  # To enable the tests during the build one needs to
+  # 1) patch `i3ipc` source adding tests to `setup.py`
+  # 2) make `pytest`, `Xvfb` and `i3` available to the test runner.
+  #    (by adding the relevant packages to `nativeBuildInputs`)
   doCheck = false;
 
   propagatedBuildInputs = [ enum-compat ];
@@ -23,6 +28,7 @@ in buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/acrisci/i3ipc-python";
     description = "An improved library to control i3wm";
-    license = pkgs.lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.ilya-kolpakov ];
+    license = lib.licenses.bsd3;
   };
 }
