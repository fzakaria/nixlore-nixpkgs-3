From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codechecker: inherit pname from codechecker-unwrapped
Date: Sat, 02 Jan 2027 15:17:22 +0000
Message-ID: <610652.patch.09572e3af2e7@nixpkgs.nixlore.dev>
In-Reply-To: <610652@nixpkgs.nixlore.dev>
References: <610652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610652/commits/09572e3af2e738d00a7fa06365e3fb6ccf853da8
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codechecker/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index ee36c30ef5a0..ba982acf4b1b 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -16,9 +16,7 @@
 }:
 
 symlinkJoin {
-  pname = "codechecker";
-
-  inherit (codechecker-unwrapped) version meta;
+  inherit (codechecker-unwrapped) pname version meta;
 
   strictDeps = true;
   __structuredAttrs = true;
