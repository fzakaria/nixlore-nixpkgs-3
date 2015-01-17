From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] nixos/tests/gitlab.nix: set TimeoutStartSec to 10min
Date: Sat, 17 Jan 2015 10:39:23 +0000
Message-ID: <5811.patch.5bafb9cf0fea@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/5bafb9cf0fea00470be4ff9b342849339297eeb4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index 2b0715e97bc9..27c65fe47e8d 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -8,6 +8,7 @@ import ./make-test.nix {
       virtualisation.memorySize = 768;
       services.gitlab.enable = true;
       services.gitlab.databasePassword = "gitlab";
+      systemd.services.gitlab.serviceConfig.TimeoutStartSec = "10min";
     };
   };
 
