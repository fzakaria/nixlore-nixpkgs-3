From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] syndication: multiple outputs
Date: Wed, 21 Jun 2017 13:58:59 +0000
Message-ID: <26748.patch.3cb42ff3c56c@nixpkgs.nixlore.dev>
In-Reply-To: <26748@nixpkgs.nixlore.dev>
References: <26748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26748/commits/3cb42ff3c56c7272cc667c62852d164aaf1a607f
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/syndication.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/kde/syndication.nix b/pkgs/applications/kde/syndication.nix
index 43a4ea005bd1..42782d449d58 100644
--- a/pkgs/applications/kde/syndication.nix
+++ b/pkgs/applications/kde/syndication.nix
@@ -12,4 +12,5 @@ mkDerivation {
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   propagatedBuildInputs = [ kio ];
+  outputs = [ "out" "dev" ];
 }
