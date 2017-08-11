From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] Merge #27074: kmod-debian-aliases: Fix source tarball URL.
Date: Fri, 11 Aug 2017 13:32:29 +0000
Message-ID: <28153.patch.ebeb8901a2d4@nixpkgs.nixlore.dev>
In-Reply-To: <28153@nixpkgs.nixlore.dev>
References: <28153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28153/commits/ebeb8901a2d47bca201901804902edeff807797d
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 02ce6963045ed2a1ed41538419a3954ead23fa51)
---
 pkgs/os-specific/linux/kmod-debian-aliases/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod-debian-aliases/default.nix b/pkgs/os-specific/linux/kmod-debian-aliases/default.nix
index eac3fb920015..a7b6561239d0 100644
--- a/pkgs/os-specific/linux/kmod-debian-aliases/default.nix
+++ b/pkgs/os-specific/linux/kmod-debian-aliases/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "22-1.1";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/k/kmod/kmod_${version}.debian.tar.xz";
+    url = "http://snapshot.debian.org/archive/debian/20160404T220610Z/pool/main/k/kmod/kmod_${version}.debian.tar.xz";
     sha256 = "0daap2n4bvjqcnksaayy6csmdb1px4r02w3xp36bcp6w3lbnqamh";
   };
 
