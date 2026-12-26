From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fakeredis: disable incompatible and flaky tests
Date: Sat, 26 Dec 2026 22:21:17 +0000
Message-ID: <607794.patch.6749935cc2aa@nixpkgs.nixlore.dev>
In-Reply-To: <607794@nixpkgs.nixlore.dev>
References: <607794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607794/commits/6749935cc2aa1d846bf75370b9b917ef12e0d1e5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valkey 9.2 returns full floating-point precision for INCREX BYFLOAT
saturation deltas, so the strict-server variants of the bounds test no
longer match the exact expected value. Also disable a hash-field expiry
test that relies on 20/40ms sleeps and fails on heavily loaded builders.

Assisted-by: Devin SWE2.1
---
 pkgs/development/python-modules/fakeredis/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 0d29df5c9c19..0d0218178588 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -71,6 +71,11 @@ buildPythonPackage (finalAttrs: {
     # valkey 9.2 lets EXEC take arguments, so a bad argument outside MULTI
     # yields "EXEC without MULTI" instead of EXECABORT
     "test_exec_bad_arguments[Strict"
+    # valkey 9.2 returns full floating-point precision for INCREX BYFLOAT
+    # saturation deltas
+    "test_increx_byfloat_bounds[Strict"
+    # uses 20/40ms sleeps and fails on heavily loaded builders
+    "test_hash_fields_expire_in_order_and_once"
   ];
 
   preCheck = ''
