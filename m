From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix: work around infinite recursion
Date: Wed, 18 Apr 2018 00:40:59 +0000
Message-ID: <39093.patch.d268450bbf20@nixpkgs.nixlore.dev>
In-Reply-To: <39093@nixpkgs.nixlore.dev>
References: <39093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39093/commits/d268450bbf20f30d632894fd8a10d1344f460b6d
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 74c37c90e210..ef96d3d14963 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -10,10 +10,10 @@
 }:
 
 let
-
   sh = busybox-sandbox-shell;
 
-  common = { name, suffix ? "", src, fromGit ? fromGit }: stdenv.mkDerivation rec {
+  fromGit' = fromGit;
+  common = { name, suffix ? "", src, fromGit ? fromGit' }: stdenv.mkDerivation rec {
     inherit name src;
     version = lib.getVersion name;
 
