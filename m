From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kresd: fix systemd dependency cycle
Date: Mon, 08 Jan 2018 14:59:56 +0000
Message-ID: <33614.patch.f19d959ef1cf@nixpkgs.nixlore.dev>
In-Reply-To: <33614@nixpkgs.nixlore.dev>
References: <33614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33614/commits/f19d959ef1cfe9c4064f7e54d9aca7f3457767f4
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unnecessary dependency of sockets.target on kresd.service causes a
dependency cycle preventing kresd.service from starting at boot:

sockets.target -> kresd.service -> basic.target -> sockets.target
---
 nixos/modules/services/networking/kresd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index 18e2ab9aebf1..b0b3a8480d1f 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -113,7 +113,6 @@ in
 
       after = [ "kresd-cachedir.service" ];
       requires = [ "kresd.socket" "kresd-cachedir.service" ];
-      wantedBy = [ "sockets.target" ];
     };
   };
 }
