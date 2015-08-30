From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] testtools: 0.9.34 -> 1.8.0
Date: Sun, 30 Aug 2015 09:47:22 +0000
Message-ID: <9549.patch.d242d7fa4710@nixpkgs.nixlore.dev>
In-Reply-To: <9549@nixpkgs.nixlore.dev>
References: <9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9549/commits/d242d7fa4710b1090e8f1bd6cc7ff7f9761f8baf
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b81bb0e247a7..d6e21e0c2824 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14073,13 +14073,14 @@ let
 
   testtools = buildPythonPackage rec {
     name = "testtools-${version}";
-    version = "0.9.34";
+    version = "1.8.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/t/testtools/${name}.tar.gz";
-      sha256 = "0s6sn9h26dif2c9sayf875x622kq8jb2f4qbc6if7gwh2sssgicn";
+      sha256 = "15yxz8d70iy1b1x6gd7spvblq0mjxjardl4vnaqasxafzc069zca";
     };
 
+    buildInputs = with self; [ pbr ];
     propagatedBuildInputs = with self; [ self.python_mimeparse self.extras lxml ];
 
     meta = {
