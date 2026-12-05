From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/72] rPackages.VectrixDB: fix build
Date: Sat, 05 Dec 2026 20:29:01 +0000
Message-ID: <598093.patch.3a0859db6f2a@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/3a0859db6f2af4777ea7778e76695ba09bb63580
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202901.j6EBN4FeW5XjswXod7pmKkwRCXVFIqGjj2TpXjNMMaw@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 78ec90dde025..989b20761e09 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2627,6 +2627,12 @@ let
       };
     });
 
+    VectrixDB = old.VectrixDB.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     XLConnect =
       let
         poi-ooxml-full = fetchurl {
