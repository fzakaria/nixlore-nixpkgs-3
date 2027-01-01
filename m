From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.99.0 -> 1.100.0
Date: Fri, 01 Jan 2027 11:32:27 +0000
Message-ID: <610112.patch.7dab6837ea8b@nixpkgs.nixlore.dev>
In-Reply-To: <610112@nixpkgs.nixlore.dev>
References: <610112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610112/commits/7dab6837ea8b62c5bcd8b9971d766be203c1e7d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 01d9c35b8666..8f169244639e 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -31,25 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "oxlint";
-  version = "1.99.0";
+  version = "1.100.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${finalAttrs.version}";
-    hash = "sha256-CKGoZ0+OMI5+dltBVCHjM0ZRZWJxNaGpVJ58+oJmvUg=";
+    hash = "sha256-fXXfMnQcOK/Jav1f4JCCl+zuqIhtehnFUoCsVxp6tgA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Wi5GJqMxDBMtn1WBNOiOVwi4aTGJpZiiKQZzhk3vG9w=";
+    hash = "sha256-6MSDGkpG0QQpOPAQ6yHEPPlctGlTQ1eYqY9N0kT8jCs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-BGAaxgTS1Z8tt5zuyEfme3SApt3u45GaK9jP5xbtqz0=";
+    hash = "sha256-rSFD8zvblPSBI4JJMaKhVjXTnUj/4NNMD1Kj/4/fW4w=";
   };
 
   dontUseCmakeConfigure = true;
