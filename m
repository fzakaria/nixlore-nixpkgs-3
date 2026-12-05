From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/68] rPackages.lisat: fix build
Date: Sat, 05 Dec 2026 20:29:04 +0000
Message-ID: <598093.patch.ceafa1545220@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/ceafa1545220c3b79f99648b51f4d44d7beff28b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202904.LuGUQ5ZpHW688BXHtYz3JUPxth_Iu_6Pn5_y6MPKAok@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 441d8beaa1f0..28c30ae28adc 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2928,6 +2928,12 @@ let
       '';
     });
 
+    lisat = old.lisat.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     littler = old.littler.overrideAttrs (attrs: {
       postInstall = ''
         install -d $out/bin $out/share/man/man1
