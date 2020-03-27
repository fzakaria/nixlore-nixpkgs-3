From: "Stig Otnes Kolstad" <stig@stigok.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: don't implicitly enable local resolver in resolvconf
Date: Fri, 27 Mar 2020 23:08:37 +0000
Message-ID: <83540.patch.e404951fe58b@nixpkgs.nixlore.dev>
In-Reply-To: <83540@nixpkgs.nixlore.dev>
References: <83540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83540/commits/e404951fe58b64da2f33126d52b47c0c28373ae1
X-GitHub-Login: stigok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't implicitly enable local resolving (resulting in `nameserver 127.0.0.1`
in */etc/resolv.conf*) when enabling unbound. Unbound may have been configured
to not even listen on the loopback device, or the system may have otherwise
been configured in a way which make local resolving undesired.

The user can instead explicitly enable local resolving using one of the two
following methods:

    networking.nameservers = [ "127.0.0.1" "::1" ];

    networking.resolvconf.useLocalResolver = true;

The implicit functionality was introduced in 01b90dc.
---
 nixos/modules/services/networking/unbound.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index baed83591e1e..738dac0e21d0 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -108,8 +108,6 @@ in
       isSystemUser = true;
     };
 
-    networking.resolvconf.useLocalResolver = mkDefault true;
-
     systemd.services.unbound = {
       description = "Unbound recursive Domain Name Server";
       after = [ "network.target" ];
