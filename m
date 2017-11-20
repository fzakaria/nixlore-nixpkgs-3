From: "Pierre Chevalier" <pierrechevalier83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdm: remove old workaround for conflicts with getty
Date: Mon, 20 Nov 2017 21:50:56 +0000
Message-ID: <31873.patch.52e17a43195c@nixpkgs.nixlore.dev>
In-Reply-To: <31873@nixpkgs.nixlore.dev>
References: <31873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31873/commits/52e17a43195cae85617d66794d46b94f788a3c32
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- There used to be a conflict between gdm and getty both trying to
  access tty1
- This conflict was fixed by running gdm on tty7 instead

(cherry picked from commit c46d4dab967572be809f302aef36ed07d4976492)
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
