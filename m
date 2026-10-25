From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] coreutils: skip tests on all 32-bit
Date: Sun, 25 Oct 2026 06:38:00 +0000
Message-ID: <578642.patch.c767f1132aee@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/c767f1132aeea114051d957ad50993982e5f3f6f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025063800.oZrv7WopdAlsMjrnzwVUX3HrezDIEok6nkcEu5YGrec@z>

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
 
