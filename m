From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] trousers: Fix build on gcc-5
Date: Mon, 11 May 2015 11:43:04 +0000
Message-ID: <7807.patch.91ecdcbf2ed4@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807/commits/91ecdcbf2ed4b8a7d7de4115026eb6e6d3108584
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc-5 defaults to gnu11, which uses newer (c99) inline semantics.

See https://gcc.gnu.org/gcc-5/porting_to.html for details
---
 pkgs/tools/security/trousers/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/trousers/default.nix b/pkgs/tools/security/trousers/default.nix
index 9d15b16a1885..ccb37ec9d5a0 100644
--- a/pkgs/tools/security/trousers/default.nix
+++ b/pkgs/tools/security/trousers/default.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-usercheck" ];
 
-  NIX_CFLAGS_COMPILE = "-DALLOW_NON_TSS_CONFIG_FILE";
+  # https://gcc.gnu.org/gcc-5/porting_to.html, search for
+  # "Different semantics for inline functions"
+  NIX_CFLAGS_COMPILE = "-DALLOW_NON_TSS_CONFIG_FILE -fgnu89-inline";
   NIX_LDFLAGS = "-lgcc_s";
 
   # Fix broken libtool file
