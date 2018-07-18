From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix check-meta
Date: Wed, 18 Jul 2018 03:25:44 +0000
Message-ID: <43718.patch.7bb2d20966fe@nixpkgs.nixlore.dev>
In-Reply-To: <43718@nixpkgs.nixlore.dev>
References: <43718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43718/commits/7bb2d20966fe5e94d769704f9f14befeb31b8a95
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index a5c8ca705231..fb74c4ee82b6 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -172,6 +172,7 @@ let
     badPlatforms = platforms;
     # Hydra build timeout
     timeout = int;
+    isHook = bool;
   };
 
   checkMetaAttr = k: v:
