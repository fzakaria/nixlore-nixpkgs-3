From: "AmatCoder" <AmatCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mednaffe: Fix segfault on shutdown
Date: Wed, 25 May 2016 06:42:05 +0000
Message-ID: <15688.patch.15dbdc59305d@nixpkgs.nixlore.dev>
In-Reply-To: <15688@nixpkgs.nixlore.dev>
References: <15688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15688/commits/15dbdc59305d0c25b8421dec368069764c505e9b
X-GitHub-Login: AmatCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/mednaffe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/mednaffe/default.nix b/pkgs/misc/emulators/mednaffe/default.nix
index 7777e73d3375..21e75a72d61c 100644
--- a/pkgs/misc/emulators/mednaffe/default.nix
+++ b/pkgs/misc/emulators/mednaffe/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   prePatch = ''
-    substituteInPlace src/mednaffe.c --replace "binpath = NULL" "binpath = \"${mednafen}/bin/mednafen\""
+    substituteInPlace src/mednaffe.c --replace "binpath = NULL" "binpath = g_strdup( \"${mednafen}/bin/mednafen\" )"
   '';
 
   buildInputs = [ pkgconfig gtk2 mednafen ];
