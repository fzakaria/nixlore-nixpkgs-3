From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Set xindy HOME to .
Date: Sun, 20 May 2018 17:53:49 +0000
Message-ID: <40826.patch.c9d55ae42600@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826/commits/c9d55ae42600bd2ab5153a7ac473c4c26a897709
X-GitHub-Login: bhipple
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
