From: =?utf-8?b?TWFyaXVzeiBgc2hkYCBHbGl3acWEc2tp?= <shd@nawia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: create dataDir on PreStart
Date: Tue, 24 Jan 2017 21:08:03 +0000
Message-ID: <22112.patch.10bb180a754d@nixpkgs.nixlore.dev>
In-Reply-To: <22112@nixpkgs.nixlore.dev>
References: <22112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22112/commits/10bb180a754dfa362afaad57ac6ce561d021b280
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index dcdc203bdc62..0cf8a573d259 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -135,6 +135,7 @@ in {
           Group = cfg.group;
           PermissionsStartOnly = true;
           ExecStart = "${cfg.package}/bin/syncthing -no-browser -home=${cfg.dataDir}";
+          PreStart = "mkdir -m 0755 -p ${cfg.dataDir}";
         };
       };
 
