From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/72] rPackages.FastJM: reduce log spam
Date: Sat, 05 Dec 2026 20:28:24 +0000
Message-ID: <598093.patch.99715fb34f46@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/99715fb34f4640935db2af32e7cd2f013a980af7
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202824.N2JOPb0Vh6Cvhl9KnVh3szMm5NPC7RvADjheIx9kmII@z>

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a153e1acd902..4074dd560de4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2279,6 +2279,13 @@ let
       patches = [ ./patches/FLAMES.patch ];
     });
 
+    FastJM = old.FastJM.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # needed to avoid "log limit exceeded" on Hydra
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-ignored-attributes";
+      };
+    });
+
     FlexReg = old.FlexReg.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
