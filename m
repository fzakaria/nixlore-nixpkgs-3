From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mdadm: Fix build on gcc-5
Date: Mon, 11 May 2015 11:43:01 +0000
Message-ID: <7807.patch.00607971721d@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807/commits/00607971721dae82e4d65ae91e891f51ada4f5e0
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc-5 defaults to gnu11, which uses newer (c99) inline semantics.

See https://gcc.gnu.org/gcc-5/porting_to.html for details
---
 pkgs/os-specific/linux/mdadm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
index a7965a70b1c7..c283ad925087 100644
--- a/pkgs/os-specific/linux/mdadm/default.nix
+++ b/pkgs/os-specific/linux/mdadm/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ groff ];
 
+  # https://gcc.gnu.org/gcc-5/porting_to.html, search for
+  # "Different semantics for inline functions"
+  NIX_CFLAGS_COMPILE = "-fgnu89-inline";
+
   preConfigure = "sed -e 's@/lib/udev@\${out}/lib/udev@' -e 's@ -Werror @ @' -i Makefile";
 
   # Force mdadm to use /var/run/mdadm.map for its map file (or
