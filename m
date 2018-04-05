From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] pythonPackages.Babel: 2.3.4 -> 2.5.3
Date: Thu, 05 Apr 2018 10:24:10 +0000
Message-ID: <38456.patch.a70c7f28889e@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/a70c7f28889e382ca6d3c380c870afcc4616d8c6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6982df62d83..c96119da0d52 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12381,14 +12381,14 @@ in {
   pygit2 = callPackage ../development/python-modules/pygit2 { };
 
   Babel = buildPythonPackage (rec {
-    name = "Babel-2.3.4";
+    name = "Babel-2.5.3";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/B/Babel/${name}.tar.gz";
-      sha256 = "0x98qqqw35xllpcama013a9788ly84z8dm1w2wwfpxh2710c8df5";
+      sha256 = "050zyi300wsyqq1cj0ajrskb5kkv0wxblz124g9yv4s3vmpwpr4c";
     };
 
-    buildInputs = with self; [ pytest ];
+    buildInputs = with self; [ pytest freezegun ];
     propagatedBuildInputs = with self; [ pytz ];
 
     meta = {
