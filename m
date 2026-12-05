From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/72] rPackages.manifoldsR: fix build
Date: Sat, 05 Dec 2026 20:28:49 +0000
Message-ID: <598093.patch.6ebf620b25a3@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/6ebf620b25a326f8b95260c4788b95556c729555
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202849.1EL34HJf8kwaZS8uwqiHydTwIHSdy9Mj6oEeXhJH6N0@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 36a273541024..a5fc916f86bd 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -900,6 +900,10 @@ let
       geos # for geos-config
     ];
     magick = [ pkgs.pkg-config ];
+    manifoldsR = with pkgs; [
+      cargo
+      rustc
+    ];
     marcxmlr = [ pkgs.pkg-config ];
     markets = [ pkgs.gsl ]; # for gsl-config
     mashr = [ pkgs.gsl ]; # for gsl-config via RcppGSL
