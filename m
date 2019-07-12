From: "Kirill Boltaev" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: install samba package
Date: Fri, 12 Jul 2019 22:14:45 +0000
Message-ID: <64683.patch.7e2a10c38876@nixpkgs.nixlore.dev>
In-Reply-To: <64683@nixpkgs.nixlore.dev>
References: <64683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64683/commits/7e2a10c3887646dc763481f3f8608ce5a8ca8fce
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/samba.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 69368441c62c..353916ebc90a 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -247,6 +247,7 @@ in
 
         security.pam.services.samba = {};
 
+        environment.systemPackages = [ pkgs.samba ];
       })
     ];
 
