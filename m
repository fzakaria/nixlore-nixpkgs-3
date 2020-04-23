From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] brevity is the soul of wit
Date: Thu, 23 Apr 2020 00:09:17 +0000
Message-ID: <85827.patch.0228da3cf57d@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/0228da3cf57df364ef02519abb1a189d8a328cd3
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/misc/resholve/resholve.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index 0f51820cc102..cf2fada1535d 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -50,8 +50,7 @@ python27Packages.buildPythonApplication {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    install resholve $out/bin/
+    install -Dm755 resholve $out/bin/
     installManPage resholve.1
   '';
   inherit doCheck;
