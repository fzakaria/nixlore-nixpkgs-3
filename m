From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lorri: add to environment.systemPackages
Date: Fri, 15 Nov 2019 15:48:43 +0000
Message-ID: <73462.patch.fd7d88f6035b@nixpkgs.nixlore.dev>
In-Reply-To: <73462@nixpkgs.nixlore.dev>
References: <73462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73462/commits/fd7d88f6035bdec48d34beee1a46228eb4dda1b6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

most likely, people enabling the lorri module also want to use it,
without explicitly having to add it to users.users.<username>.packages.

cc @curiousleo @Profpatsch
---
 nixos/modules/services/development/lorri.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
index 618785ee53ca..68264ee869d1 100644
--- a/nixos/modules/services/development/lorri.nix
+++ b/nixos/modules/services/development/lorri.nix
@@ -41,5 +41,7 @@ in {
         Restart = "on-failure";
       };
     };
+
+    environment.systemPackages = [ pkgs.lorri ];
   };
 }
