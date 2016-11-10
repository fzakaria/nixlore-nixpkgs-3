From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update dnscrypt-proxy.nix
Date: Thu, 10 Nov 2016 03:12:21 +0000
Message-ID: <20303.patch.5b465e31dae2@nixpkgs.nixlore.dev>
In-Reply-To: <20303@nixpkgs.nixlore.dev>
References: <20303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20303/commits/5b465e31dae200322155f955ea164c4905655e10
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed caps
---
 nixos/modules/services/networking/dnscrypt-proxy.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
index 57a2303b9fa9..04d5a690c8bd 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy.nix
@@ -277,8 +277,6 @@ in
         ExecStart = "${dnscrypt-proxy}/bin/dnscrypt-proxy ${toString daemonArgs}";
         Restart = "always";
         User = "dnscrypt-proxy";
-        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
-        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         PrivateTmp = true;
         PrivateDevices = true;
         ProtectHome = true;
