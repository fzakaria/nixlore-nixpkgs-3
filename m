From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/73] fix: use py3 with pkgs
Date: Tue, 26 Nov 2019 03:11:03 +0000
Message-ID: <74242.patch.bb9ad3804757@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/bb9ad38047579ac0944504ccc9ac12ccd6ef7fe8
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
index c34b523ec07c..c7ca219c88e0 100644
--- a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "03v41wk1gmgmyl31j7a3pav52gfv2faibj1jnpj3ycwcv4cch5w5";
   };
 
- buildInputs = [ glib python3 gtk3 pam python3.pkgs.pygobject3 ];
+ buildInputs = [ glib (python3.withPackages (pp: with pp; [ pygobject3 ])) gtk3 pam ];
 
  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
