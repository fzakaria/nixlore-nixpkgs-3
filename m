From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: version-gate libgit2_2 override
Date: Thu, 24 Dec 2026 05:55:50 +0000
Message-ID: <606791.patch.f3123ddf2baf@nixpkgs.nixlore.dev>
In-Reply-To: <606791@nixpkgs.nixlore.dev>
References: <606791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606791/commits/f3123ddf2baf4ec99ef57404c75be1a0472aa5e4
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/tools/package-management/nix/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index fa1b69d3ce43..318ae2469e88 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -248,8 +248,9 @@ lib.makeExtensible (
           src = removeFunctionalTests commonDisabledTests src;
         }).overrideScope
           (
-            _: _: {
-              libgit2 = pkgs.libgit2_2;
+            finalScope: _: {
+              libgit2 =
+                if lib.versionAtLeast finalScope.version "2.37pre20261220" then pkgs.libgit2_2 else pkgs.libgit2;
             }
           );
 
