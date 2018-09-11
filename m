From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow doCheck config of buildGoPackage
Date: Tue, 11 Sep 2018 23:27:18 +0000
Message-ID: <46552.patch.7d238e6da8a2@nixpkgs.nixlore.dev>
In-Reply-To: <46552@nixpkgs.nixlore.dev>
References: <46552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46552/commits/7d238e6da8a2146ab3c76d52b5ec2fd6dd59444e
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 9b6f80e0f837..3faa4c268ac0 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -170,6 +170,7 @@ go.stdenv.mkDerivation (
     runHook postBuild
   '';
 
+  doCheck = args.doCheck or false;
   checkPhase = args.checkPhase or ''
     runHook preCheck
 
