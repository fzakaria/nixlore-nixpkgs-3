From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nihstro: move env variable into env
Date: Tue, 15 Dec 2026 00:25:26 +0000
Message-ID: <602585.patch.a8fe6ce66f97@nixpkgs.nixlore.dev>
In-Reply-To: <602585@nixpkgs.nixlore.dev>
References: <602585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602585/commits/a8fe6ce66f97fbcf2de0535c8d01bd7e31d2a895
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if stdenv exports this variable explicitly, morally it belongs in env.
---
 pkgs/by-name/ni/nihstro/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nihstro/package.nix b/pkgs/by-name/ni/nihstro/package.nix
index 19a789074abb..cfbfbb288f77 100644
--- a/pkgs/by-name/ni/nihstro/package.nix
+++ b/pkgs/by-name/ni/nihstro/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # shader_bytecode.h specializes std::make_unsigned, which clang rejects by default.
   # azahar builds nihstro's headers with the same flag.
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-invalid-specialization";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-invalid-specialization";
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
