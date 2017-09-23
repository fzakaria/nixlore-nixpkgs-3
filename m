From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flake8-future-import: Add patch to fix tests.
Date: Sat, 23 Sep 2017 15:40:57 +0000
Message-ID: <29705.patch.2ed28a755b43@nixpkgs.nixlore.dev>
In-Reply-To: <29705@nixpkgs.nixlore.dev>
References: <29705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29705/commits/2ed28a755b438a8269b566589058f9ec4cd9412b
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-future-import/default.nix               | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flake8-future-import/default.nix b/pkgs/development/python-modules/flake8-future-import/default.nix
index f00c1fe21661..b8c542bfa346 100644
--- a/pkgs/development/python-modules/flake8-future-import/default.nix
+++ b/pkgs/development/python-modules/flake8-future-import/default.nix
@@ -1,4 +1,5 @@
-{ lib, fetchFromGitHub, buildPythonPackage, python, flake8, six }:
+{ lib, fetchFromGitHub, buildPythonPackage, python, flake8, six,
+  fetchpatch }:
 
 buildPythonPackage rec {
   pname = "flake8-future-import";
@@ -11,6 +12,17 @@ buildPythonPackage rec {
     rev = version;
     sha256 = "0622bdcfa588m7g8igag6hf4rhjdwh74yfnrjwlxw4vlqhg344k4";
   };
+
+  patches = [
+    # Tests in 0.4.3 are broken. We can remove this patch after
+    # the next release.
+    (fetchpatch {
+      url = "https://github.com/xZise/flake8-future-import/commit/b4f5a06b22c574fb5270574d1420715667768d5c.patch";
+      sha256 = "14ixsgyarclck1a9hpsn460hm4r9ydg7zh4kn7nmgx21wd35kwbi";
+    })
+  ];
+
+
   propagatedBuildInputs = [ flake8 six ];
   meta = {
     homepage = https://github.com/xZise/flake8-future-import;
