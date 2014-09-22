From: "Joe Fiorini" <joe@joefiorini.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Allow ansible to install on darwin platforms
Date: Mon, 22 Sep 2014 14:12:15 +0000
Message-ID: <4207.patch.e47b77810996@nixpkgs.nixlore.dev>
In-Reply-To: <4207@nixpkgs.nixlore.dev>
References: <4207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4207/commits/e47b778109960397ee3c9fdd7e11c4242e54673c
X-GitHub-Login: joefiorini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using this package on my Yosemite install of OS X and it works great. It also pretty closely follows the Homebrew recipe that most OS X users use, so I think we can open it up to other OS X users.
---
 pkgs/tools/system/ansible/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/ansible/default.nix b/pkgs/tools/system/ansible/default.nix
index b3d40712926c..4bc41f5d04e4 100644
--- a/pkgs/tools/system/ansible/default.nix
+++ b/pkgs/tools/system/ansible/default.nix
@@ -32,6 +32,6 @@ pythonPackages.buildPythonPackage rec {
     description = "A simple automation tool";
     license = licenses.gpl3;
     maintainers = [ maintainers.joamaki ];
-    platforms = platforms.linux; # Only tested on Linux
+    platforms = platforms.linux ++ [ "x86_64-darwin" ];
   };
 }
