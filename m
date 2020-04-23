From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] drop unnecessary dontStrip
Date: Thu, 23 Apr 2020 00:09:19 +0000
Message-ID: <85827.patch.1321e2a2e024@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/1321e2a2e0246da6c88483ad3b3a2d30c7cab871
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/deps.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index 5ba7c47365ea..94bcdcb5827e 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -94,7 +94,6 @@ rec {
     propagatedBuildInputs = with python27Packages; [ six typing ];
 
     doCheck = true;
-    dontStrip = true;
 
     preBuild = ''
       build/dev.sh all
