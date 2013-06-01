From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rxvt_unicode with perl extension enabled by default
Date: Sat, 01 Jun 2013 09:38:03 +0000
Message-ID: <582.patch.eda08654002d@nixpkgs.nixlore.dev>
In-Reply-To: <582@nixpkgs.nixlore.dev>
References: <582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582/commits/eda08654002d0295261d30d09a78b982ee2ecae0
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccb521cdced2..47095fb84ee3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7924,11 +7924,6 @@ let
 
   # = urxvt
   rxvt_unicode = callPackage ../applications/misc/rxvt_unicode {
-    perlSupport = false;
-  };
-
-  # = urxvt
-  rxvt_unicode_with_perl = callPackage ../applications/misc/rxvt_unicode {
     perlSupport = true;
   };
 
