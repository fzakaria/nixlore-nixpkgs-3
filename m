From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pytestflakes: 0.2 -> 1.0.0
Date: Fri, 17 Jul 2015 14:51:56 +0000
Message-ID: <8868.patch.2d63c94be98e@nixpkgs.nixlore.dev>
In-Reply-To: <8868@nixpkgs.nixlore.dev>
References: <8868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8868/commits/2d63c94be98ef318452b4c533e239f24515b8e09
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2191a362cab..e43764bb02f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2432,10 +2432,12 @@ let
   };
 
   pytestflakes = buildPythonPackage rec {
-    name = "pytset-flakes-0.2";
+    name = "pytest-flakes-${version}";
+    version = "1.0.0";
+
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/p/pytest-flakes/pytest-flakes-0.2.zip";
-      sha256 = "0n4mc2kaqasxmj8jid7jlss7nwgz4qgglcwdyrqvh08dilnp354i";
+      url = "https://pypi.python.org/packages/source/p/pytest-flakes/${name}.tar.gz";
+      sha256 = "0vvfprga6k4v2zq1qsr3yq1bjl22vygfsnvyn3hh80cc2386dk6h";
     };
 
     propagatedBuildInputs = with self ; [ pytest pyflakes pytestcache ];
