From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] gitlab: add all necessary gem groups
Date: Wed, 10 Jul 2019 00:15:34 +0000
Message-ID: <64550.patch.55896125990c@nixpkgs.nixlore.dev>
In-Reply-To: <64550@nixpkgs.nixlore.dev>
References: <64550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64550/commits/55896125990cf7d29484a2bbb6495b41ca1e25cf
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitlab/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 53f53e471649..a386d3e63221 100644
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
