From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ssdp: fix build
Date: Sat, 26 Dec 2026 16:22:42 +0000
Message-ID: <607691.patch.6843030a13b7@nixpkgs.nixlore.dev>
In-Reply-To: <607691@nixpkgs.nixlore.dev>
References: <607691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607691/commits/6843030a13b787e2fb3c109722d93379e09ffc76
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssdp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssdp/default.nix b/pkgs/development/python-modules/ssdp/default.nix
index 164715087cc2..6b19f09847b8 100644
--- a/pkgs/development/python-modules/ssdp/default.nix
+++ b/pkgs/development/python-modules/ssdp/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   flit-scm,
   pygments,
   pytest-cov-stub,
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   build-system = [
-    flit-core
+    flit-core_3
     flit-scm
   ];
 
