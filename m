From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkchecker: fix darwin build
Date: Sun, 26 Feb 2017 11:23:40 +0000
Message-ID: <23208.patch.abe6116c7afd@nixpkgs.nixlore.dev>
In-Reply-To: <23208@nixpkgs.nixlore.dev>
References: <23208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23208/commits/abe6116c7afd9ca66cb69b072edde054cc83b5f5
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/linkchecker/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index 59699076a3ac..d6906fdc554f 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -26,6 +26,10 @@ python2Packages.buildPythonApplication rec {
   checkPhase = ''
     # the mime test fails for me...
     rm tests/test_mimeutil.py
+    ${lib.optionalString stdenv.isDarwin ''
+    # network tests fails on darwin
+    rm tests/test_network.py
+    ''}
     make test PYTESTOPTS="--tb=short" TESTS="tests/test_*.py tests/logger/test_*.py"
   '';
 
