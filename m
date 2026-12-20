From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memcached: enable strictDeps, structuredAttrs, use hash
Date: Sun, 20 Dec 2026 18:05:33 +0000
Message-ID: <605145.patch.ad3f13f0daad@nixpkgs.nixlore.dev>
In-Reply-To: <605145@nixpkgs.nixlore.dev>
References: <605145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605145/commits/ad3f13f0daad4488b1c1cd07d3e75d37025b9a71
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memcached/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
index 205d792eee46..1dbcb43f74b3 100644
--- a/pkgs/by-name/me/memcached/package.nix
+++ b/pkgs/by-name/me/memcached/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://memcached.org/files/memcached-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-Go7PQjtSgUf4+3oe82Io4J5wXKWPj4qi78CefUO1sT4=";
+    hash = "sha256-Go7PQjtSgUf4+3oe82Io4J5wXKWPj4qi78CefUO1sT4=";
   };
 
   configureFlags = [
@@ -29,10 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
   ];
 
+  strictDeps = true;
+
   env.NIX_CFLAGS_COMPILE = toString (
     [ "-Wno-error=deprecated-declarations" ] ++ lib.optional stdenv.hostPlatform.isDarwin "-Wno-error"
   );
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Distributed memory object caching system";
     homepage = "http://memcached.org/";
