From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pythonPackages.jsondate: in sorted order in python-packages
Date: Thu, 30 Nov 2017 13:03:25 +0000
Message-ID: <32202.patch.cf62c0e88421@nixpkgs.nixlore.dev>
In-Reply-To: <32202@nixpkgs.nixlore.dev>
References: <32202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32202/commits/cf62c0e88421bf94d95517ad39576ff080210fc6
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b33f7def95b..a23eada7f424 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10046,6 +10046,8 @@ in {
     inherit (self) systemd pytest;
   };
 
+  jsondate = callPackage ../development/python-modules/jsondate { };
+
   jsonnet = buildPythonPackage {
     inherit (pkgs.jsonnet) name src;
     # Python 3 is not yet supported https://github.com/google/jsonnet/pull/335
@@ -24413,8 +24415,6 @@ EOF
 
   ephem = callPackage ../development/python-modules/ephem { };
 
-  jsondate = callPackage ../development/python-modules/jsondate { };
-
 });
 
 in fix' (extends overrides packages)
