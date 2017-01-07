From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] debianutils: fix typo breaking build
Date: Sat, 07 Jan 2017 17:53:33 +0000
Message-ID: <21739.patch.1925a8a60cdb@nixpkgs.nixlore.dev>
In-Reply-To: <21739@nixpkgs.nixlore.dev>
References: <21739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21739/commits/1925a8a60cdb5ab3478f434218b1b4fd3b6205c1
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/debianutils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/debianutils/default.nix b/pkgs/tools/misc/debianutils/default.nix
index bd95ac3d28ac..4a63a5b58b59 100644
--- a/pkgs/tools/misc/debianutils/default.nix
+++ b/pkgs/tools/misc/debianutils/default.nix
@@ -26,7 +26,7 @@ in stdenv.mkDerivation rec {
        The specific utilities included are: add-shell installkernel ischroot remove-shell run-parts savelog tempfile which 
     '';
     downloadPage = https://packages.debian.org/sid/debianutils;
-    license = with stdenv.lib.license; [ gpl2Plus publicDomain smail ];
+    license = with stdenv.lib.licenses; [ gpl2Plus publicDomain smail ];
     maintainers = [];
     platforms = stdenv.lib.platforms.all;
   };
