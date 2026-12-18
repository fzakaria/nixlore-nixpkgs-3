From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.fakeredis: set __darwinAllowLocalNetworking
Date: Fri, 18 Dec 2026 23:03:35 +0000
Message-ID: <604439.patch.20d62fd83d4e@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/20d62fd83d4e9e8c5a3be37100fe073dd49f2efb
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fakeredis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 6f729fabd26c..087d1a3e7516 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -78,6 +78,8 @@ buildPythonPackage (finalAttrs: {
     "test_increx_byfloat_bounds[Strict"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     redisTestPort=6390
   '';
