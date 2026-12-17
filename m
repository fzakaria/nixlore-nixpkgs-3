From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] bftools: add default maintainer
Date: Thu, 17 Dec 2026 08:16:44 +0000
Message-ID: <603569.patch.4ef5184aba3d@nixpkgs.nixlore.dev>
In-Reply-To: <603569@nixpkgs.nixlore.dev>
References: <603569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603569/commits/4ef5184aba3de7233a3bcde1900edeb43b1ee604
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217081644.NA4gB5X5S5pQ-2biZhTR5m7GC-wU0xueIwepSPl-JII@z>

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
