From: "Zach Coyle" <zach.coyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-cobol: enable on darwin
Date: Tue, 12 Feb 2019 03:58:24 +0000
Message-ID: <55618.patch.e64a9f006f0b@nixpkgs.nixlore.dev>
In-Reply-To: <55618@nixpkgs.nixlore.dev>
References: <55618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55618/commits/e64a9f006f0bde879bc0ab7570005c546986a428
X-GitHub-Login: zachcoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gnu-cobol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gnu-cobol/default.nix b/pkgs/development/compilers/gnu-cobol/default.nix
index 3ac14565946c..ae27964ae8f0 100644
--- a/pkgs/development/compilers/gnu-cobol/default.nix
+++ b/pkgs/development/compilers/gnu-cobol/default.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = https://sourceforge.net/projects/open-cobol/;
     license = licenses.gpl3;
     maintainers = with maintainers; [ ericsagnes the-kenny ];
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ darwin;
   };
 }
