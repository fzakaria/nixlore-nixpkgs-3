From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] rxvt-unicode: fix eval
Date: Sun, 27 Oct 2019 10:49:43 +0000
Message-ID: <72074.patch.0d7c433ab34b@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/0d7c433ab34baf6b56f21cd7c9a4494b99118044
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rxvt-unicode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rxvt-unicode/default.nix b/pkgs/applications/misc/rxvt-unicode/default.nix
index 6512f402ffbd..3dd9013b9b42 100644
--- a/pkgs/applications/misc/rxvt-unicode/default.nix
+++ b/pkgs/applications/misc/rxvt-unicode/default.nix
@@ -55,8 +55,8 @@ stdenv.mkDerivation {
     (enableFeature unicode3Support "unicode3")
   ];
 
-  LDFLAGS = [ "-lfontconfig" "-lXrender" "-lpthread" ];
-  CFLAGS = [ "-I${freetype.dev}/include/freetype2" ];
+  env.LDFLAGS = "-lfontconfig -lXrender -lpthread";
+  env.CFLAGS = "-I${freetype.dev}/include/freetype2";
 
   preConfigure =
     ''
