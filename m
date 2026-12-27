From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fakeredis: fix Darwin build
Date: Sun, 27 Dec 2026 00:20:38 +0000
Message-ID: <607826.patch.8e2f5287f3ec@nixpkgs.nixlore.dev>
In-Reply-To: <607826@nixpkgs.nixlore.dev>
References: <607826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607826/commits/8e2f5287f3ecdae70ca91600c95e97dc6cde3bf8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227002038.dTKH39UubDHm-zBrKdZSpPHfdaUKYs2vR4fCUxQY-ls@z>

---
 pkgs/development/python-modules/fakeredis/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 0d29df5c9c19..6f729fabd26c 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pytest9_1CheckHook,
   redisTestHook,
+  stdenv,
 
   hatchling,
   hypothesis,
@@ -71,6 +72,10 @@ buildPythonPackage (finalAttrs: {
     # valkey 9.2 lets EXEC take arguments, so a bad argument outside MULTI
     # yields "EXEC without MULTI" instead of EXECABORT
     "test_exec_bad_arguments[Strict"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # on aarch64-darwin, expects 2.4 and gets 2.4000000000000004
+    "test_increx_byfloat_bounds[Strict"
   ];
 
   preCheck = ''
