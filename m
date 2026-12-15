From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bftools: add default maintainer
Date: Tue, 15 Dec 2026 14:41:29 +0000
Message-ID: <602796.patch.4ef5184aba3d@nixpkgs.nixlore.dev>
In-Reply-To: <602796@nixpkgs.nixlore.dev>
References: <602796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602796/commits/4ef5184aba3de7233a3bcde1900edeb43b1ee604
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215144129.7qypVv_vTRnmVjVXPs9gwvBfn73nps4VmBItDEjRuVo@z>

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/bf/bftools/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86de3fc8b7d8..c5a397efdd69 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29632,6 +29632,12 @@
     githubId = 164197;
     name = "techknowlogick";
   };
+  technics3 = {
+    email = "theo.barnouin@france-bioimaging.org";
+    name = "technics3";
+    github = "technics3";
+    githubId = 62108509;
+  };
   technobaboo = {
     github = "technobaboo";
     githubId = 4541968;
diff --git a/pkgs/by-name/bf/bftools/package.nix b/pkgs/by-name/bf/bftools/package.nix
index 67a5485652a2..cb6aaaca3e2d 100644
--- a/pkgs/by-name/bf/bftools/package.nix
+++ b/pkgs/by-name/bf/bftools/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
     homepage = "https://www.openmicroscopy.org/bio-formats/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ technics3 ];
   };
 })
