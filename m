From: "Pierre Chevalier" <pierrechevalier83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdm: remove old workaround for conflicts with getty
Date: Sun, 19 Nov 2017 11:00:29 +0000
Message-ID: <31820.patch.69aefc8545d8@nixpkgs.nixlore.dev>
In-Reply-To: <31820@nixpkgs.nixlore.dev>
References: <31820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31820/commits/69aefc8545d8776edb1efd05ab983941a01ba9eb
X-GitHub-Login: pierrechevalier83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- There used to be a conflict between gdm and getty both trying to
  access tty1
- This conflict was fixed by running gdm on tty7 instead
---
 nixos/modules/services/x11/display-managers/gdm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 45a67ac040b8..07642a8b13db 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -122,7 +122,6 @@ in
       "rc-local.service"
       "systemd-machined.service"
       "systemd-user-sessions.service"
-      "getty@tty1.service"
     ];
 
     systemd.services.display-manager.serviceConfig = {
