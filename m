From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adapta-backgrounds: 0.5.1.1 -> 0.5.2.3
Date: Fri, 22 Dec 2017 20:08:58 +0000
Message-ID: <32987.patch.bcf7218fde01@nixpkgs.nixlore.dev>
In-Reply-To: <32987@nixpkgs.nixlore.dev>
References: <32987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32987/commits/bcf7218fde0125a3922964969fcc239837b7cc2f
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/adapta-backgrounds/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/misc/adapta-backgrounds/default.nix b/pkgs/data/misc/adapta-backgrounds/default.nix
index 35655cf851b3..41f704e750c5 100644
--- a/pkgs/data/misc/adapta-backgrounds/default.nix
+++ b/pkgs/data/misc/adapta-backgrounds/default.nix
@@ -2,21 +2,21 @@
 
 stdenv.mkDerivation rec {
   name = "adapta-backgrounds-${version}";
-  version = "0.5.1.1";
+  version = "0.5.2.3";
 
   src = fetchFromGitHub {
     owner = "adapta-project";
     repo = "adapta-backgrounds";
     rev = version;
-    sha256 = "00gwiraq6c9jh1xl5mmmi5fdj9l3r75ii5wk8jnw856qvrajhxyq";
+    sha256 = "0n0ggcxinja81lasmpviqq3l4jiwb05bs8r5aah1im2zvls1g007";
   };
 
   nativeBuildInputs = [ autoreconfHook  ];
 
   meta = with stdenv.lib; {
-    description = "A wallpaper collection for adapta-project";
+    description = "Wallpaper collection for adapta-project";
     homepage = https://github.com/adapta-project/adapta-backgrounds;
-    license = with licenses; [ gpl2 cc-by-sa-30 ];
+    license = with licenses; [ gpl2 cc-by-sa-40 ];
     platforms = platforms.all;
     maintainers = [ maintainers.romildo ];
   };
