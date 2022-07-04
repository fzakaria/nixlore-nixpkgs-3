From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Mon, 04 Jul 2022 19:11:44 +0000
Message-ID: <63869.c1174118492@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-1174118492
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue (NixOS 22.05 on a Surface Pro 3). I worked around it by forcing the old behavior (`Type = simple` and `Restart = on-failure`) with this hacky module:

```nix
{ config, lib, ... }:

# Workaround for an issue where the Wireguard module doesn't bring up peers 
# when the peer unit fails, often because of DNS not being available at
# system startup. See: https://github.com/NixOS/nixpkgs/issues/63869
#
# Also watch: https://github.com/NixOS/nixpkgs/pull/140890

with lib;
let
  peerUnitServiceName = peer:
    let
      dynamicRefreshEnabled = peer.peer.dynamicEndpointRefreshSeconds != 0;
      keyToUnitName = replaceChars
        [ "/" "-"    " "     "+"     "="      ]
        [ "-" "\\x2d" "\\x20" "\\x2b" "\\x3d" ];
      unitName = keyToUnitName peer.peer.publicKey;
      refreshSuffix = optionalString dynamicRefreshEnabled "-refresh";
    in
      "wireguard-${peer.interfaceName}-peer-${unitName}${refreshSuffix}";
  cfg = config.networking.wireguard;
  allPeers = flatten
    (mapAttrsToList (interfaceName: interfaceCfg:
      map (peer: { inherit interfaceName peer;}) interfaceCfg.peers
    ) cfg.interfaces);
  peerServiceNames = map peerUnitServiceName allPeers;
  serviceOverride = serviceName:
    nameValuePair serviceName {
      serviceConfig = {
        Type = mkForce "simple";
        Restart = "on-failure";
        RestartSec = "5";
      };
    };
in {
  systemd.services = listToAttrs (map serviceOverride peerServiceNames);
}
```

> I believe wireguard setup should be more robust and resilient against unstable network configuration. Mainly because bug is present in the default "out of the box" configuration, and user must do some amount of research to mitigate the issue.

+1, a minimal Wireguard setup should not require comparatively arcane DHCP tweaks.
