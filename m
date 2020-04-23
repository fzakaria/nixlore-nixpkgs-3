From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] use recurseIntoAttrs
Date: Thu, 23 Apr 2020 00:09:11 +0000
Message-ID: <85827.patch.4098b2f08a39@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/4098b2f08a39b510726fd3091370a527ddd1b25d
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ef09f7fad10..0cea12f548f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6971,7 +6971,7 @@ in
 
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
-  resholve = callPackage ../development/misc/resholve { };
+  resholve = recurseIntoAttrs (callPackage ../development/misc/resholve { });
 
   reuse = callPackage ../tools/package-management/reuse { };
 
