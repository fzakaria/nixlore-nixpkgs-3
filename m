From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/54] dlib: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:09 +0000
Message-ID: <607221.patch.649989dbb04d@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/649989dbb04dfa0a02f2f8e3bc3eebc66f57aaf0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134409.6MYTed3iqBnDX9RJUOS2vWGqm8F1je0hGk9jsW5bDos@z>

---
 pkgs/by-name/dl/dlib/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index bd8a63cb6f50..fb331fa57c46 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -86,10 +86,7 @@
     tests = {
       python-dlib = python3Packages.dlib;
       pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-      cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "dlib" ];
-        package = finalAttrs.finalPackage;
-      };
+      cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
     };
     inherit
       cudaSupport
@@ -106,6 +103,7 @@
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ christopherpoole ];
     pkgConfigModules = [ "dlib-1" ];
+    cmakeConfigModules = [ "dlib" ];
     platforms = lib.platforms.unix;
   };
 })
