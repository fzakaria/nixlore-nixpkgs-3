From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] fdr: mark broken
Date: Thu, 01 Jun 2017 15:09:33 +0000
Message-ID: <26300.patch.ad5f65a41bfa@nixpkgs.nixlore.dev>
In-Reply-To: <26300@nixpkgs.nixlore.dev>
References: <26300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26300/commits/ad5f65a41bfaabd64455f4c2dc82cb3a0959a413
X-GitHub-Login: cynic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fdr requires Qt >= 5.7, which is not available in this release.
---
 pkgs/applications/science/programming/fdr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
index a82027a628f3..5437716c1f8d 100644
--- a/pkgs/applications/science/programming/fdr/default.nix
+++ b/pkgs/applications/science/programming/fdr/default.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation {
     license = licenses.unfreeRedistributable;
     platforms = platforms.linux;
     maintainers = with maintainers; [ nickhu ];
+    broken = true; # requires Qt 5.7 or later (not available in NixOS 17.03)
   };
 }
