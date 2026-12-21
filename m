From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiconv, iconv: use GNU libiconv for static FreeBSD builds
Date: Mon, 21 Dec 2026 23:35:55 +0000
Message-ID: <605765.patch.f2cbf9d56970@nixpkgs.nixlore.dev>
In-Reply-To: <605765@nixpkgs.nixlore.dev>
References: <605765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605765/commits/f2cbf9d569700b3fa41515af6fe613eebf3c4ae5
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/top-level/all-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82362873bd6..2aaedd7591d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5434,10 +5434,10 @@ with pkgs;
     memHierarchy = "L3:16/64/8192K,L2:16/64/2048K,L1:8/64/16K";
   };
 
-  # GNU libc provides libiconv so systems with glibc don't need to
-  # build libiconv separately. Additionally, Apple forked/repackaged
-  # libiconv, so build and use the upstream one with a compatible ABI,
-  # and BSDs include libiconv in libc.
+  # GNU libc, musl, NetBSD and FreeBSD provide iconv in libc, so they
+  # don't need a separate libiconv. Static FreeBSD binaries are an exception
+  # because they cannot load libc's conversion modules.
+  # Apple ships a fork of libiconv, so Darwin needs a compatible ABI.
   #
   # We also provide `libiconvReal`, which will always be a standalone libiconv,
   # just in case you want it regardless of platform.
@@ -5448,8 +5448,8 @@ with pkgs;
         "musl"
         "nblibc"
         "wasilibc"
-        "fblibc"
       ]
+      || (stdenv.hostPlatform.libc == "fblibc" && !stdenv.hostPlatform.isStatic)
     then
       libcIconv pkgs.libc
     else if stdenv.hostPlatform.isDarwin then
@@ -5485,7 +5485,7 @@ with pkgs;
       lib.getBin libc
     else if stdenv.hostPlatform.isDarwin then
       lib.getBin libiconv
-    else if stdenv.hostPlatform.isFreeBSD then
+    else if stdenv.hostPlatform.isFreeBSD && !stdenv.hostPlatform.isStatic then
       lib.getBin freebsd.iconv
     else
       lib.getBin libiconvReal;
