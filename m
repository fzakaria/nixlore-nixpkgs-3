From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/72] rPackages.OdysseusPathwayModule: fix UTF-8 locale build
Date: Sat, 05 Dec 2026 20:29:19 +0000
Message-ID: <598093.patch.34cf90fd256f@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/34cf90fd256f7ede5a24e060416d325b022af483
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202919.0fBJJLbhfZZ1i9Aw4xkNjJ62qe39iBXc6MUgNKPQzOo@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4c3eae3968a7..ffd45e6d5b6c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2457,6 +2457,12 @@ let
       };
     });
 
+    OdysseusPathwayModule = old.OdysseusPathwayModule.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     OpenMx = old.OpenMx.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
