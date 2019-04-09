From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Correct path for svg-tikz
Date: Tue, 09 Apr 2019 10:49:02 +0000
Message-ID: <59207.patch.da4a4ab4554e@nixpkgs.nixlore.dev>
In-Reply-To: <59207@nixpkgs.nixlore.dev>
References: <59207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59207/commits/da4a4ab4554e0fdf74db66dfe46c485359427c03
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eae6aa61ffab..f0457250df71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8237,7 +8237,7 @@ in
 
   svg2tikz = python27Packages.svg2tikz;
 
-  svg-tikz = (callPackage ../tools/typesetting/svg2tikz {}).svg_tikz {};
+  svg-tikz = (callPackage ../tools/typesetting/svgtikz { }).svg_tikz { };
 
   pew = callPackage ../development/tools/pew {};
   pipenv = callPackage ../development/tools/pipenv {};
