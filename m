From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Added rxvt_unicode_with_perl
Date: Sat, 01 Jun 2013 09:38:02 +0000
Message-ID: <582.patch.11f49e0275bb@nixpkgs.nixlore.dev>
In-Reply-To: <582@nixpkgs.nixlore.dev>
References: <582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582/commits/11f49e0275bb16e90272f0593ab8fd5cecb0b031
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index babbad9109b8..ccb521cdced2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7927,6 +7927,11 @@ let
     perlSupport = false;
   };
 
+  # = urxvt
+  rxvt_unicode_with_perl = callPackage ../applications/misc/rxvt_unicode {
+    perlSupport = true;
+  };
+
   sakura = callPackage ../applications/misc/sakura {
     inherit (gnome) vte;
   };
