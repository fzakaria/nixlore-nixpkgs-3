From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/68] rPackages.rapidxlsx: fix build
Date: Sat, 05 Dec 2026 20:28:45 +0000
Message-ID: <598093.patch.6d98a36e0947@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/6d98a36e09477476717da6fec213d943f674d22f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202845.TNO7bL-Lh0eoENn0if9yxCaiMDXZ-c_Ys_vn_tEt6ms@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 596c6aa86416..6032915e23ae 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -968,6 +968,10 @@ let
     rGEDI = [ pkgs.gsl ]; # for gsl-config
     rJava = [ pkgs.stripJavaArchivesHook ];
     ragg = [ pkgs.pkg-config ];
+    rapidxlsx = with pkgs; [
+      cargo
+      rustc
+    ];
     rapport = [ pkgs.which ];
     rapportools = [ pkgs.which ];
     ratioOfQsprays = [ pkgs.pkg-config ];
