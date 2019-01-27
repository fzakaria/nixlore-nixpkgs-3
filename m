From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi, nixos/unifi: add erictapen as maintainer
Date: Sun, 27 Jan 2019 16:30:11 +0000
Message-ID: <54708.patch.38f23046a350@nixpkgs.nixlore.dev>
In-Reply-To: <54708@nixpkgs.nixlore.dev>
References: <54708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54708/commits/38f23046a350bd20a03a7927527c79e4b5b68e77
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unifi.nix | 1 +
 pkgs/servers/unifi/default.nix              | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index ac10e77ba306..89b9ac4eadf5 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -184,4 +184,5 @@ in
 
   };
 
+  meta.maintainers = with lib.maintainers; [ erictapen ];
 }
diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 525543fa44e4..fd04ec78fc87 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -35,6 +35,7 @@ let
       description = "Controller for Ubiquiti UniFi access points";
       license = licenses.unfree;
       platforms = platforms.unix;
+      maintainers = with maintainers; [ erictapen ];
     };
   };
 
