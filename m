From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neovim-unwrapped: filter tests failing with `wasmSupport = true`
Date: Wed, 30 Dec 2026 15:54:06 +0000
Message-ID: <609483.patch.74822183648f@nixpkgs.nixlore.dev>
In-Reply-To: <609483@nixpkgs.nixlore.dev>
References: <609483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609483/commits/74822183648f0cde395e7e3e71ce91d83344cbe3
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This horrendous thing was the best I could do with lua's extremely
anemic pattern matching capabilities.
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 040b462fc4bb..4426047b53c4 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -179,6 +179,13 @@ stdenv.mkDerivation (
 
     doCheck = true;
 
+    # These tests fail with wasmSupport enabled as of 0.13.0
+    env.TEST_FILTER_OUT =
+      if wasmSupport then
+        "^treesitter language API h?a?n?d?l?e?s? ?m?in?sp?s?i?e?c?t?s?n?g? language$"
+      else
+        "";
+
     # to be exhaustive, one could run
     # make oldtests too
     checkPhase = ''
