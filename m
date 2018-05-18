From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cjdns: fix service for i686
Date: Fri, 18 May 2018 20:29:06 +0000
Message-ID: <40740.patch.c136194bd665@nixpkgs.nixlore.dev>
In-Reply-To: <40740@nixpkgs.nixlore.dev>
References: <40740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40740/commits/c136194bd66588c223c4c4b7afffa8d05bd4a51c
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

service failed to start because of MemoryDenyWriteExecute = true,
which seems not to work on i686
---
 nixos/modules/services/networking/cjdns.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 12c2677c3368..39b62bdc7094 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -260,7 +260,8 @@ in
         RestartSec = 1;
         CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW CAP_SETUID";
         ProtectSystem = true;
-        MemoryDenyWriteExecute = true;
+        # Doesn't work on i686, causing service to fail
+        MemoryDenyWriteExecute = !pkgs.stdenv.isi686;
         ProtectHome = true;
         PrivateTmp = true;
       };
