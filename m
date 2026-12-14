From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/49] nix: use boost193
Date: Mon, 14 Dec 2026 21:11:09 +0000
Message-ID: <602490.patch.030a06ce8b80@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/030a06ce8b80c2eb0d28f2985b10454d0783bd2c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211109.IZ_j1yuJjuc7EpdjtEb9uBKCGUPJWUpMOQlRTOxW-ho@z>

---
 pkgs/tools/package-management/nix/default.nix      | 4 ++--
 pkgs/tools/package-management/nix/dependencies.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index b8deee2d730b..2eedc7bcef6d 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -235,8 +235,8 @@ lib.makeExtensible (
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = removeFunctionalTests commonDisabledTests src;
-        }).overrideScope
-          (_: _: { boost = pkgs.boost193; });
+        }).appendPatches
+          [ ];
 
       git = addTests "git" self.nixComponents_git.nix-everything;
 
diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index 4bd41e3618c2..89a322d9874a 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -19,7 +19,7 @@ regular@{
       initialMarkStackSize = 1048576;
     };
 
-    # https://github.com/NixOS/nix/issues/16180
-    boost = pkgs.boost189;
+    # Use newer boost for bugfixes.
+    boost = pkgs.boost193;
   };
 }
