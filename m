From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libmemcached: enable strictDeps
Date: Sun, 27 Dec 2026 10:34:15 +0000
Message-ID: <607988.patch.867ce538c909@nixpkgs.nixlore.dev>
In-Reply-To: <607988@nixpkgs.nixlore.dev>
References: <607988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607988/commits/867ce538c9094ac26f3da2f4ff045bf4f15e2d8b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmemcached/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libmemcached/package.nix b/pkgs/by-name/li/libmemcached/package.nix
index 9a4553d22000..9104ff29fc83 100644
--- a/pkgs/by-name/li/libmemcached/package.nix
+++ b/pkgs/by-name/li/libmemcached/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ libevent ];
   propagatedBuildInputs = [ cyrus_sasl ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   nativeCheckInputs = [
