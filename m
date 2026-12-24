From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pstree: lower priority below psmisc
Date: Thu, 24 Dec 2026 01:53:11 +0000
Message-ID: <606739.patch.c089acd6d680@nixpkgs.nixlore.dev>
In-Reply-To: <606739@nixpkgs.nixlore.dev>
References: <606739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606739/commits/c089acd6d680b46e9b88db4d414c7b75eaf2b935
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5f6ec441754c4308dde2c2d8525e8f8d6c09540)
---
 pkgs/by-name/ps/pstree/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/pstree/package.nix b/pkgs/by-name/ps/pstree/package.nix
index de1f07c2ea9f..c95232211241 100644
--- a/pkgs/by-name/ps/pstree/package.nix
+++ b/pkgs/by-name/ps/pstree/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.booxter ];
     platforms = lib.platforms.unix;
-    priority = 5; # Lower than psmisc also providing pstree on Linux platforms
+    priority = 10; # Prefer psmisc, which also provides pstree on Linux.
     mainProgram = "pstree";
   };
 }
