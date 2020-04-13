From: "Javier Candeira" <javier@candeira.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lorri: add direnv as service dependency
Date: Mon, 13 Apr 2020 12:05:47 +0000
Message-ID: <85144.patch.58751a5bed52@nixpkgs.nixlore.dev>
In-Reply-To: <85144@nixpkgs.nixlore.dev>
References: <85144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85144/commits/58751a5bed52d7167fe4f8ac744df18ba50f0066
X-GitHub-Login: candeira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The readme at  https://github.com/target/lorri says:
    Enable the daemon service. Set services.lorri.enable = true; in your NixOS configuration.nix or your home-manager home.nix.
    This will automatically install both the lorri command and direnv (both required for the nextsteps).

However, it was not true of direnv. It wasn't getting installed. Now it will.
---
 nixos/modules/services/development/lorri.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
index c843aa56d133..5a5bea0c8266 100644
--- a/nixos/modules/services/development/lorri.nix
+++ b/nixos/modules/services/development/lorri.nix
@@ -42,6 +42,6 @@ in {
       };
     };
 
-    environment.systemPackages = [ pkgs.lorri ];
+    environment.systemPackages = [ pkgs.lorri pkgs.direnv ];
   };
 }
