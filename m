From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "redmine: mark as broken"
Date: Fri, 03 Nov 2017 22:27:09 +0000
Message-ID: <31211.patch.e2a3c9cdeb7a@nixpkgs.nixlore.dev>
In-Reply-To: <31211@nixpkgs.nixlore.dev>
References: <31211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31211/commits/e2a3c9cdeb7a1389ccff1ae5f686f26a68c36f60
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f9c9c1dac85444be95e970bced3d7dbbf7c7086d.
---
 pkgs/applications/version-management/redmine/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/version-management/redmine/default.nix b/pkgs/applications/version-management/redmine/default.nix
index f2786b15f344..0cb498fec069 100644
--- a/pkgs/applications/version-management/redmine/default.nix
+++ b/pkgs/applications/version-management/redmine/default.nix
@@ -67,8 +67,5 @@ in stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = [ maintainers.garbas ];
     license = licenses.gpl2;
-    # Marked as broken due to needing an update for security issues.
-    # See: https://github.com/NixOS/nixpkgs/issues/18856
-    broken = true;
   };
 }
