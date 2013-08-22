From: "Gergely Risko" <gergely@risko.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils: add amd64 as additional target when on i686-linux
Date: Thu, 22 Aug 2013 16:48:17 +0000
Message-ID: <857.patch.d46c17075bba@nixpkgs.nixlore.dev>
In-Reply-To: <857@nixpkgs.nixlore.dev>
References: <857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/857/commits/d46c17075bba1f06c16b4730d4d662111bebaec4
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index ca763a5e1fb3..3d1ca2044814 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -51,7 +51,8 @@ stdenv.mkDerivation rec {
         " --enable-fix-loongson2f-nop"
       + stdenv.lib.optionalString (cross != null) " --target=${cross.config}"
       + stdenv.lib.optionalString gold " --enable-gold"
-      + stdenv.lib.optionalString deterministic " --enable-deterministic-archives";
+      + stdenv.lib.optionalString deterministic " --enable-deterministic-archives"
+      + (if stdenv.system == "i686-linux" then " --enable-targets=x86_64-linux-gnu" else "");
 
   enableParallelBuilding = true;
       
