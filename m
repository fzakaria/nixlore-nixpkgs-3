From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] WIP
Date: Sun, 30 Dec 2018 05:50:22 +0000
Message-ID: <53064.patch.0fefe26307ec@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/0fefe26307ecc17a7dd3fa0fdc685db61ace21dd
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/edk2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 7623e368e3a0..82b9d2e9782f 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -19,7 +19,7 @@ buildPythonEnv = buildPackages.python2.withPackages(ps: [ps.tkinter]);
 pythonEnv = python2.withPackages(ps: [ps.tkinter]);
 
 targetArch = envToArch targetPlatform;
-hostArch = envToArch buildPlatform;
+hostArch = envToArch hostPlatform;
 
 edk2 = stdenv.mkDerivation {
   name = "edk2-2017-12-05";
