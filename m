From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Fix callPackage
Date: Mon, 29 Jan 2018 10:56:36 +0000
Message-ID: <34379.patch.7cca2b42ef1c@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/7cca2b42ef1cc70dfe1e906ad86463fc91c09da6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 095d38cbe5e5..d9106cf25c52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7780,7 +7780,7 @@ with pkgs;
 
   pprof = callPackage ../development/tools/profiling/pprof { };
 
-  pyprof2calltree = callPackage ../development/tools/profiling/pyprof2calltree { };
+  pyprof2calltree = pythonPackages.callPackage ../development/tools/profiling/pyprof2calltree { };
 
   prelink = callPackage ../development/tools/misc/prelink { };
 
