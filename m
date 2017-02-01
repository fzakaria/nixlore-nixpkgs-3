From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heroku: fix pg:psql command
Date: Wed, 01 Feb 2017 10:08:28 +0000
Message-ID: <22338.patch.4feb72b99f26@nixpkgs.nixlore.dev>
In-Reply-To: <22338@nixpkgs.nixlore.dev>
References: <22338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22338/commits/4feb72b99f266d2fa092c726a9a540c7a6e76749
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/heroku/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
index d3f2702d9864..7f1fa64781ea 100644
--- a/pkgs/development/tools/heroku/default.nix
+++ b/pkgs/development/tools/heroku/default.nix
@@ -17,6 +17,8 @@ let
 
   fhsEnv = buildFHSUserEnv {
     name = "heroku-fhs-env";
+    # heroku requires psql to run `heroku pg:psql` command
+    targetPkgs = pkgs: [ pkgs.postgresql ];
   };
 
   heroku = stdenv.mkDerivation rec {
