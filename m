From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Less agressive patch.
Date: Mon, 21 May 2018 11:28:45 +0000
Message-ID: <40877.patch.5a72c8c5e5d4@nixpkgs.nixlore.dev>
In-Reply-To: <40877@nixpkgs.nixlore.dev>
References: <40877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40877/commits/5a72c8c5e5d4c292f79e3e989e8727f226c6493a
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/backport-dylib-command-size-limit.patch       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/backport-dylib-command-size-limit.patch b/pkgs/development/compilers/ghc/backport-dylib-command-size-limit.patch
index f670deeebc90..d0d94717d9c4 100644
--- a/pkgs/development/compilers/ghc/backport-dylib-command-size-limit.patch
+++ b/pkgs/development/compilers/ghc/backport-dylib-command-size-limit.patch
@@ -6,7 +6,7 @@ index acd0d61..3e83c15 100644
                        ++ pkg_framework_opts
                        ++ debug_opts
                        ++ thread_opts
-+                      ++ (if (platformOS platform `elem` [OSDarwin, OSiOS]) then [ "-Wl,-dead_strip_dylibs", "-Wl,-dead_strip" ] else [])
++                      ++ (if (platformOS platform `elem` [OSDarwin]) then [ "-Wl,-dead_strip_dylibs" ] else [])
                      ))
  
  exeFileName :: Bool -> DynFlags -> FilePath
