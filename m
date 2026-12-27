From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.tzdata: fix build on NetBSD
Date: Sun, 27 Dec 2026 10:59:25 +0000
Message-ID: <607996.patch.6c6a4219cdd5@nixpkgs.nixlore.dev>
In-Reply-To: <607996@nixpkgs.nixlore.dev>
References: <607996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607996/commits/6c6a4219cdd592e8471982f36915503d24fa7ca2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to the flags for FreeBSD above, but not all of them are needed.
---
 pkgs/by-name/tz/tzdata/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 1a8b291597c4..56dfcd94416a 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS+=-DUSE_TIMEX_T=1"
     "CFLAGS+=-DMKTIME_FITS_IN\\(min,max\\)=0"
     "CFLAGS+=-DEXTERN_TIMEOFF=1"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isNetBSD [
+    "CFLAGS+=-DUSE_TIMEX_T=1"
+    "CFLAGS+=-DMKTIME_FITS_IN\\(min,max\\)=0"
   ];
 
   enableParallelBuilding = true;
