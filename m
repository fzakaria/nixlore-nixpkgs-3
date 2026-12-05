From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/68] rPackages.FeNEU: fix UTF-8 locale build
Date: Sat, 05 Dec 2026 20:29:18 +0000
Message-ID: <598093.patch.ca7b5b3bc2f9@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/ca7b5b3bc2f941798753ba303042578f4c949aed
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202918.-DmoHLks_9gR32-fgLmcAITZj9lvKw9v7lGJpxw8spE@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0ca9a9287ae3..4c3eae3968a7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2393,6 +2393,12 @@ let
       };
     });
 
+    FeNEU = old.FeNEU.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     FlexReg = old.FlexReg.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
