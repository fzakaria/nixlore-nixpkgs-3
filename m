From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] busyboxBootstrap: Use glibc instead of musl as it is broken for many archs
Date: Sun, 31 May 2015 02:30:31 +0000
Message-ID: <8081.patch.495fbc03c404@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081/commits/495fbc03c404bf5d04343dce4c2468e1c1527769
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cde523aadd42..bb30abfe9d18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9221,7 +9221,7 @@ let
   busybox = callPackage ../os-specific/linux/busybox { };
 
   busyboxBootstrap = busybox.override {
-    useMusl = true;
+    useMusl = false; # Broken for all systems except x86_64-linux
     enableStatic = true;
     enableMinimal = true;
     extraConfig = ''
