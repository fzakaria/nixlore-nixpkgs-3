From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/72] rPackages.rstanarm: disable parallel building
Date: Sat, 05 Dec 2026 20:29:23 +0000
Message-ID: <598093.patch.a482c6b51d28@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/a482c6b51d28a534f29365c379ab1520ddba68ff
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202923.KYRiKjv9BY97h2SdXelK3G1uO4VZlOw5SdRm-GKMGMc@z>

---
 pkgs/development/r-modules/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5ee6ab90e111..05f9eb0d1423 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3270,6 +3270,9 @@ let
         # needed to avoid "log limit exceeded" on Hydra
         NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-ignored-attributes";
       };
+
+      # consumes a lot of resources in parallel
+      enableParallelBuilding = false;
     });
 
     rvisidata = old.rvisidata.overrideAttrs (attrs: {
