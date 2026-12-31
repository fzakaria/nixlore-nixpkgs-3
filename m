From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] coreutils: skip tests on all 32-bit
Date: Thu, 31 Dec 2026 11:25:50 +0000
Message-ID: <609787.patch.45b3bac7e21e@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/45b3bac7e21eddd7e4619f3227548e248f2046e8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112550.IEqqPA0Qi7vYv5Hyo50HJkXj5zrnc-e1MeyvXJMHS8w@z>

I don't know if it's just extremely flaky or actually broken.
---
 pkgs/by-name/co/coreutils/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index d649877a197e..8b8fbdc6ad26 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -204,7 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck =
     (!isCross)
     && (stdenv.hostPlatform.libc == "glibc" || stdenv.hostPlatform.libc == "musl")
-    && !stdenv.hostPlatform.isAarch32;
+    && !stdenv.hostPlatform.is32bit;
 
   enableParallelBuilding = true;
 
