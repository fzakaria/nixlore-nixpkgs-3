From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nixos/lix-remote-build: mkForce the builders to override the default null
Date: Fri, 01 Jan 2027 09:52:55 +0000
Message-ID: <610097.patch.a852534b41e9@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/a852534b41e9b0f3a2c23b70555035ed8ee9bea3
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 345f9fd3dc199e699250068bef6664bf1471d035)
---
 nixos/modules/config/lix-remote-build.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
index 76f785617978..c30278770157 100644
--- a/nixos/modules/config/lix-remote-build.nix
+++ b/nixos/modules/config/lix-remote-build.nix
@@ -25,6 +25,7 @@ let
     optionalString
     types
     versionAtLeast
+    mkForce
     ;
 
   cfg = config.lix;
@@ -215,6 +216,6 @@ in
         }
       ];
 
-    nix.settings.builders = "@${configFile}";
+    nix.settings.builders = mkForce "@${configFile}";
   };
 }
