From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fakeredis: set __darwinAllowLocalNetworking
Date: Sun, 27 Dec 2026 00:20:39 +0000
Message-ID: <607826.patch.2136e1d8f8e3@nixpkgs.nixlore.dev>
In-Reply-To: <607826@nixpkgs.nixlore.dev>
References: <607826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607826/commits/2136e1d8f8e3191020bb7d7fef4a9e607882aef9
X-GitHub-Login: mdaniels5757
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
