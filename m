From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] beets: Switch to using fetchFromGitHub.
Date: Mon, 29 Dec 2014 00:26:20 +0000
Message-ID: <5496.patch.4b58ebb35608@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/4b58ebb35608de8c21c0ffd64fcdf924506dcc9c
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for doing this is because the package on PyPI is missing some
files needed for running the test suite (for example:
test/test_completion.sh).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/audio/beets/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index c04a224c1c27..893bef7ea102 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -1,12 +1,15 @@
-{ stdenv, fetchurl, buildPythonPackage, pythonPackages, python }:
+{ stdenv, fetchFromGitHub, buildPythonPackage, pythonPackages, python }:
 
 buildPythonPackage rec {
-  name = "beets-1.3.9";
+  name = "beets-${version}";
+  version = "1.3.9";
   namePrefix = "";
 
-  src = fetchurl {
-    url = "http://pypi.python.org/packages/source/b/beets/${name}.tar.gz";
-    md5 = "0211b4abfe7887da22c1413e761fdcb4";
+  src = fetchFromGitHub {
+    owner = "sampsyo";
+    repo = "beets";
+    rev = "v${version}";
+    sha256 = "1srhkiyjqx6i3gn20ihf087l5pa77yh5b81ivc52lj491fda7xqk";
   };
 
   # tests depend on $HOME setting
