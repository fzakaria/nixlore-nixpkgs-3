From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python-traceback2: make tests optional
Date: Sun, 30 Aug 2015 09:47:27 +0000
Message-ID: <9549.patch.11827f95a2a4@nixpkgs.nixlore.dev>
In-Reply-To: <9549@nixpkgs.nixlore.dev>
References: <9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9549/commits/11827f95a2a4c26332e8fab0b7680fbcd6b3bb97
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8cbc648e2f17..836448893871 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14291,7 +14291,10 @@ let
       url = "https://pypi.python.org/packages/source/t/traceback2/${name}.tar.gz";
       md5 = "9e9723f4d70bfc6308fa992dd193c400";
     };
-    buildInputs = with pythonPackages; [ pbr pip ];
+    doCheck = false;
+    buildInputs = with self; [ pbr pip ] ++
+      stdenv.lib.optional doCheck [ unittest2 testtools ];
+    propagatedBuildInputs = with self; [ linecache2 ];
     meta = {
       description = "Backports of the traceback module";
       homepage = https://github.com/testing-cabal/traceback2;
