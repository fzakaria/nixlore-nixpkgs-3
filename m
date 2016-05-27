From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSUserEnv: fix for when libc doesn't have lib64 folder
Date: Fri, 27 May 2016 14:58:30 +0000
Message-ID: <15757.patch.3938f7255d1c@nixpkgs.nixlore.dev>
In-Reply-To: <15757@nixpkgs.nixlore.dev>
References: <15757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15757/commits/3938f7255d1cc272b6b3cf6daa1097c961c6e24d
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-chrootenv/env.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-chrootenv/env.nix b/pkgs/build-support/build-fhs-chrootenv/env.nix
index 01d75727f0bf..acb8354c4631 100644
--- a/pkgs/build-support/build-fhs-chrootenv/env.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/env.nix
@@ -162,7 +162,9 @@ let
 
     # copy gcc libs
     cp -rsHf ${chosenGcc.cc.lib}/lib/*   lib32/
-    cp -rsHf ${chosenGcc.cc.lib}/lib64/* lib64/
+    if [ -d ${chosenGcc.cc.lib}/lib64/ ]; then
+      cp -rsHf ${chosenGcc.cc.lib}/lib64/* lib64/
+    fi
 
     # symlink 32-bit ld-linux.so
     ln -s ${staticUsrProfileTarget}/lib/32/ld-linux.so.2 lib/
