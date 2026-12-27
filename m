From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmemcached: fix `checkPhase` on sandboxed Darwin
Date: Sun, 27 Dec 2026 03:16:16 +0000
Message-ID: <607875.patch.8ed19f40e122@nixpkgs.nixlore.dev>
In-Reply-To: <607875@nixpkgs.nixlore.dev>
References: <607875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607875/commits/8ed19f40e122a57a7c59db0dc4999cef3b96dd16
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require local network access [1]:

bind(): Operation not permitted
failed to listen on TCP port 13541: Operation not permitted
---
 pkgs/by-name/li/libmemcached/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libmemcached/package.nix b/pkgs/by-name/li/libmemcached/package.nix
index 9a4553d22000..25880495034d 100644
--- a/pkgs/by-name/li/libmemcached/package.nix
+++ b/pkgs/by-name/li/libmemcached/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     ctestCheckHook
     memcached
