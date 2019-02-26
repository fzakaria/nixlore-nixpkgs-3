From: "Benjamin" <BenSchZA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix documentation example for `jupyter.kernels`
Date: Tue, 26 Feb 2019 16:43:34 +0000
Message-ID: <56415.patch.d0eb9b491b0a@nixpkgs.nixlore.dev>
In-Reply-To: <56415@nixpkgs.nixlore.dev>
References: <56415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56415/commits/d0eb9b491b0a1ff2bf1a30ed1014d805dbabd44b
X-GitHub-Login: BenSchZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variable loading fails when using the example for `kernels` config, due to incorrect syntax. The error being something along the lines of `path not found`.
---
 nixos/modules/services/development/jupyter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index f20860af6e12..2ec3c0a95d03 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -118,15 +118,15 @@ in {
           in {
             displayName = "Python 3 for machine learning";
             argv = [
-              "$ {env.interpreter}"
+              "${env.interpreter}"
               "-m"
               "ipykernel_launcher"
               "-f"
               "{connection_file}"
             ];
             language = "python";
-            logo32 = "$ {env.sitePackages}/ipykernel/resources/logo-32x32.png";
-            logo64 = "$ {env.sitePackages}/ipykernel/resources/logo-64x64.png";
+            logo32 = "${env.sitePackages}/ipykernel/resources/logo-32x32.png";
+            logo64 = "${env.sitePackages}/ipykernel/resources/logo-64x64.png";
           };
         }
       '';
