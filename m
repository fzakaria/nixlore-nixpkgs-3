From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] binutilsCross: Unless we are targeting darwin, override real binutils
Date: Tue, 07 Feb 2017 17:30:51 +0000
Message-ID: <22526.patch.c8b8f0c7c931@nixpkgs.nixlore.dev>
In-Reply-To: <22526@nixpkgs.nixlore.dev>
References: <22526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22526/commits/c8b8f0c7c931e7a87e4c60d0dc975d365abad4a9
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d2b4cf52014..5f4b4bcba177 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6086,7 +6086,7 @@ in
 
   binutilsCross = assert crossSystem != null; lowPrio (forceNativeDrv (
     if crossSystem.libc == "libSystem" then darwin.cctools_cross
-    else binutils.override {
+    else binutils-raw.override {
       noSysDirs = true;
       cross = crossSystem;
     }));
