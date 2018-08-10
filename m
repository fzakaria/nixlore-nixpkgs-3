From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] Set xindy HOME to .
Date: Fri, 10 Aug 2018 11:15:55 +0000
Message-ID: <44867.patch.c9d55ae42600@nixpkgs.nixlore.dev>
In-Reply-To: <44867@nixpkgs.nixlore.dev>
References: <44867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44867/commits/c9d55ae42600bd2ab5153a7ac473c4c26a897709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index a6c6f712afd7..8e7551b4e410 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -314,7 +314,7 @@ xindy = stdenv.mkDerivation {
   inherit (common) src;
 
   # If unset, xindy will try to mkdir /homeless-shelter
-  HOME = "/tmp/homeless-shelter";
+  HOME = ".";
 
   prePatch = "cd utils/xindy";
   # hardcode clisp location
