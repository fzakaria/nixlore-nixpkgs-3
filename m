From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] heroku: pass command line arguments in
Date: Wed, 01 Feb 2017 10:08:27 +0000
Message-ID: <22338.patch.539881ef08ed@nixpkgs.nixlore.dev>
In-Reply-To: <22338@nixpkgs.nixlore.dev>
References: <22338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22338/commits/539881ef08ed53d5704ae4aeb6a9c1ed01dc09ee
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/heroku/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
index e78c7a7ff9a5..d3f2702d9864 100644
--- a/pkgs/development/tools/heroku/default.nix
+++ b/pkgs/development/tools/heroku/default.nix
@@ -69,6 +69,6 @@ in writeTextFile {
   executable = true;
   text = ''
     #!${bash}/bin/bash -e
-    ${fhsEnv}/bin/heroku-fhs-env ${heroku}/bin/heroku
+    ${fhsEnv}/bin/heroku-fhs-env ${heroku}/bin/heroku "$@"
   '';
 }
