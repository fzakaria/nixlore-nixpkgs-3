From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fixup: Remove x=x lines in all-packages.nix
Date: Thu, 15 Jan 2015 22:02:47 +0000
Message-ID: <5794.patch.76583470c5e7@nixpkgs.nixlore.dev>
In-Reply-To: <5794@nixpkgs.nixlore.dev>
References: <5794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5794/commits/76583470c5e7ee1c6951475e3aaff1266c38f717
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdb456209961..f2b345c084f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4540,10 +4540,7 @@ let
     inherit pkgs ctags writeScriptBin;
   };
 
-  ctodo = callPackage ../applications/misc/ctodo {
-    cmake = cmake;
-    ncurses = ncurses;
-  };
+  ctodo = callPackage ../applications/misc/ctodo { };
 
   cmake = callPackage ../development/tools/build-managers/cmake { };
 
