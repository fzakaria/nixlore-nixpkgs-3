From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] build-fhs-chrootenv: fix gcc libs on i686
Date: Tue, 22 Apr 2014 23:19:25 +0000
Message-ID: <2355.patch.c92cbaeefe1c@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355/commits/c92cbaeefe1ce0495d064bef273e903daaf60815
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-chrootenv/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/build-fhs-chrootenv/default.nix b/pkgs/build-support/build-fhs-chrootenv/default.nix
index 38bd3623d29e..b325c22a25a1 100644
--- a/pkgs/build-support/build-fhs-chrootenv/default.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/default.nix
@@ -141,10 +141,6 @@ let
 
     # copy content of targetPaths
     cp -rsf ${staticUsrProfileTarget}/lib/* lib/
-
-    # copy gcc libs
-    cp -rsf ${choosenGcc.gcc}/lib/* lib/
-
   '';
 
   # setup /lib, /lib32 and /lib64
