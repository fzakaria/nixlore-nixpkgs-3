From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] pythonPackages.inflection: in sorted order in python-packages
Date: Thu, 30 Nov 2017 13:03:24 +0000
Message-ID: <32202.patch.037e35da2dc9@nixpkgs.nixlore.dev>
In-Reply-To: <32202@nixpkgs.nixlore.dev>
References: <32202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32202/commits/037e35da2dc93c0017a24a02918ad1d458b340ba
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fccf0317268..2b33f7def95b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9709,6 +9709,8 @@ in {
     };
   };
 
+  inflection = callPackage ../development/python-modules/inflection { };
+
   influxdb = buildPythonPackage rec {
     name = "influxdb-4.0.0";
 
@@ -24413,8 +24415,6 @@ EOF
 
   jsondate = callPackage ../development/python-modules/jsondate { };
 
-  inflection = callPackage ../development/python-modules/inflection { };
-
 });
 
 in fix' (extends overrides packages)
