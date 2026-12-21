From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libssh2: fix static builds on BSD
Date: Mon, 21 Dec 2026 15:40:44 +0000
Message-ID: <605586.patch.d19934a264a8@nixpkgs.nixlore.dev>
In-Reply-To: <605586@nixpkgs.nixlore.dev>
References: <605586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605586/commits/d19934a264a88c5487c226f70e6e905f4858d14f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libssh2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 1e2299e9075e..d4b0542ba3d0 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -116,6 +116,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  # The examples link against static libcrypto without using its pkg-config flags.
+  env = lib.optionalAttrs (stdenv.hostPlatform.isBSD && stdenv.hostPlatform.isStatic) {
+    LDFLAGS = "-pthread";
+  };
+
   passthru.tests = {
     inherit
       aria2
