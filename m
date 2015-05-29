From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add "haskellPackages" binaries to the unstable channel.
Date: Fri, 29 May 2015 09:27:47 +0000
Message-ID: <8054.patch.c5d132c2eab7@nixpkgs.nixlore.dev>
In-Reply-To: <8054@nixpkgs.nixlore.dev>
References: <8054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8054/commits/c5d132c2eab7be4c2c16cd6120c1f9d63fa8afd1
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index b2f1fb152624..8d26d08a2c94 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -214,6 +214,7 @@ let
       };
 
       haskell.compiler = packagePlatforms pkgs.haskell-ng.compiler;
+      haskellPackages = packagePlatforms pkgs.haskellPackages;
 
       strategoPackages = {
         sdf = linux;
