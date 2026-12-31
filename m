From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp: disable broken test on darwin
Date: Thu, 31 Dec 2026 12:46:12 +0000
Message-ID: <609804.patch.1ecfaea2ac08@nixpkgs.nixlore.dev>
In-Reply-To: <609804@nixpkgs.nixlore.dev>
References: <609804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609804/commits/1ecfaea2ac08f45409842e0ef978e79943bc255d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be reverted when upstream releases the fix:
https://github.com/PrefectHQ/fastmcp/issues/8154
---
 pkgs/development/python-modules/fastmcp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 5051685252b2..13a002b5bff3 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -156,6 +156,11 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # floating point error
     "test_index_retrieval[float32-quantization1-1-metric0-3]"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Remove when upstream releases the fix for:
+    # https://github.com/PrefectHQ/fastmcp/issues/8154
+    "test_rejects_unlisted_host_or_origin_for_open_session"
   ];
 
   disabledTestPaths = [
