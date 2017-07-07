From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] syndication: multiple outputs
Date: Fri, 07 Jul 2017 20:28:01 +0000
Message-ID: <27224.patch.dd3f3de3e3d7@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224/commits/dd3f3de3e3d746522a854a7fd695eeeeb6008a71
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
