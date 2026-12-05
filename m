From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/72] rPackages.DesignLibrary: fix build
Date: Sat, 05 Dec 2026 20:28:57 +0000
Message-ID: <598093.patch.045053c54d92@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/045053c54d92b3e43120a4382938ce32d219abc9
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202857.5sYeX_1UCVPAIc8_mgKYmlaO9_GVxbBO7SdDuh9_ers@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5b46e3984232..dfd787ef3f8a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2350,6 +2350,12 @@ let
       };
     });
 
+    DesignLibrary = old.DesignLibrary.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     EcoEnsemble = old.EcoEnsemble.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
