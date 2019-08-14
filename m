From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] gitlab: add all necessary gem groups
Date: Wed, 14 Aug 2019 13:22:31 +0000
Message-ID: <66622.patch.8b0f6c170018@nixpkgs.nixlore.dev>
In-Reply-To: <66622@nixpkgs.nixlore.dev>
References: <66622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66622/commits/8b0f6c170018972e0bc1fabf767b9b1605b35b54
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55896125990cf7d29484a2bbb6495b41ca1e25cf)
---
 pkgs/applications/version-management/gitlab/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 0d0e8bc5ad06..9ef29b363415 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -18,7 +18,9 @@ let
           dontBuild = false;
         };
       };
-    groups = [ "default" "unicorn" "ed25519" "metrics" ];
+    groups = [
+      "default" "unicorn" "ed25519" "metrics" "development" "puma" "test"
+    ];
     # N.B. omniauth_oauth2_generic and apollo_upload_server both provide a
     # `console` executable.
     ignoreCollisions = true;
