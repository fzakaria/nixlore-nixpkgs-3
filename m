From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixos/systemd: configure the gshadow database
Date: Thu, 24 Dec 2026 09:06:05 +0000
Message-ID: <606823.patch.73ed7fe2a42c@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/73ed7fe2a42c75b53349024564de3685562f725e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090605.XsyIU8P0mT9ojwwQt6NxswNVdg45qZZ4t_zXEJxgz04@z>

When nss_systemd is enabled, list it as handling group shadow entries.
---
 nixos/modules/system/boot/systemd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c52779595d7b..fa5bfcbb6fb9 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -633,6 +633,11 @@ in
           (mkAfter [ "systemd" ])
         ]
       );
+      gshadow = (
+        mkMerge [
+          (mkAfter [ "systemd" ])
+        ]
+      );
     };
 
     environment.systemPackages = [ cfg.package ];
