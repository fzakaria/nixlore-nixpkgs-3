From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.pylast: 0.5.11 -> 1.8.0
Date: Sat, 24 Jun 2017 21:44:53 +0000
Message-ID: <26825.patch.d114cbb669c7@nixpkgs.nixlore.dev>
In-Reply-To: <26825@nixpkgs.nixlore.dev>
References: <26825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26825/commits/d114cbb669c7a1be18ab89d8ed0c1d3517c99ab5
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 427fac20e41e..7235ae0a3625 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12928,15 +12928,17 @@ in {
 
   pylast = buildPythonPackage rec {
     name = "pylast-${version}";
-    version = "0.5.11";
+    version = "1.8.0";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pylast/${name}.tar.gz";
-      sha256 = "bf35820be35447d55564d36072d40b09ac8a7fd41a6f1a7a9d408f4d0eaefac4";
+      sha256 = "85f8dd96aef0ccba5f80379c3d7bc1fabd72f59aebab040daf40a8b72268f9bd";
     };
 
-    # error: invalid command 'test'
-    doCheck = false;
+    propagatedBuildInputs = with self; [
+      certifi
+      six
+    ];
 
     meta = {
       homepage = http://code.google.com/p/pylast/;
