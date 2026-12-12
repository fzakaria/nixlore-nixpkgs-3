From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] protobuf: 36.2 -> 37.0
Date: Sat, 12 Dec 2026 15:19:15 +0000
Message-ID: <601400.patch.e3a6c38c8c00@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e3a6c38c8c0022f5918c5b75bcde13043d0f4bcb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151915.Tm4e3wPowre_w4ZYdyOQnY7HV0uNVuqXvCpDyAF1WkE@z>

Diff: https://github.com/protocolbuffers/protobuf/compare/v36.2...v37.0

Changelog: https://github.com/protocolbuffers/protobuf/releases/tag/v37.0
---
 pkgs/development/python-modules/protobuf/7.nix | 4 ++--
 pkgs/top-level/all-packages.nix                | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf/7.nix b/pkgs/development/python-modules/protobuf/7.nix
index 2d407bc45ce1..19cefbca9685 100644
--- a/pkgs/development/python-modules/protobuf/7.nix
+++ b/pkgs/development/python-modules/protobuf/7.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "protobuf";
-  version = "7.36.2";
+  version = "7.37.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-SX0EY/8zFmgdpsC56NBstGXWGrzgC2E6tCImF1ZE0bs=";
+    hash = "sha256-DYBZDMTZp7DvllN/6eTctavJIZ7qEcjx21kVaUCo6mg=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93e60fc846fa..e4072adac12c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5898,7 +5898,7 @@ with pkgs;
 
   # this version should align with the static protobuf version linked into python3.pkgs.tensorflow
   # $ nix-shell -I nixpkgs=$(git rev-parse --show-toplevel) -p python3.pkgs.tensorflow --run "python3 -c 'import google.protobuf; print(google.protobuf.__version__)'"
-  protobuf = protobuf_36;
+  protobuf = protobuf_37;
 
   inherit
     ({
