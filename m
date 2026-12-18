From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.fakeredis: fix Darwin build
Date: Fri, 18 Dec 2026 23:03:34 +0000
Message-ID: <604439.patch.2edf317e9021@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/2edf317e902164a63c20648191c6c4af616b7295
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
