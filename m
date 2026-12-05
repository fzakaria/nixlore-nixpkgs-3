From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/68] rPackages.statuser: fix UTF-8 locale build
Date: Sat, 05 Dec 2026 20:29:20 +0000
Message-ID: <598093.patch.c3fe6f1c6cb3@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/c3fe6f1c6cb3a638f139c03e465c6eb26bd1a7cf
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202920.srvY5DJTdFaiAwtTFs30gUYIP00W05ZU9XO-EH6-Dbc@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ffd45e6d5b6c..24142f1595fa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3314,6 +3314,12 @@ let
       '';
     });
 
+    statuser = old.statuser.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     symengine = old.symengine.overrideAttrs (_: {
       preConfigure = ''
         rm configure
