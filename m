From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] znapzend service: fix reload
Date: Tue, 18 Apr 2017 23:15:59 +0000
Message-ID: <25009.patch.725b84be1890@nixpkgs.nixlore.dev>
In-Reply-To: <25009@nixpkgs.nixlore.dev>
References: <25009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25009/commits/725b84be18907fb3c4ab00f3a0394c774d8ab67f
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 648089f90b7b..6dd455cb7570 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -23,11 +23,11 @@ in
         path = with pkgs; [ znapzend zfs mbuffer openssh ];
 
         script = ''
-          znapzend
+          exec znapzend
         '';
 
         reload = ''
-          /bin/kill -HUP $MAINPID
+          ${pkgs.coreutils}/bin/kill -HUP $MAINPID
         '';
       };
     };
