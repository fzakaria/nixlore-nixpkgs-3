From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Sat, 25 Jul 2020 08:23:10 +0000
Message-ID: <81172.c663827633@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-663827633
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the response, but somehow it doesn't work for me:
```
nixos-rebuild switch --upgrade --show-trace
unpacking channels...
building Nix...
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:275:5:
while evaluating 'foldr' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:52:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:139:12:
while evaluating 'fold'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:55:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:59:8:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:132:50, called from undefined position:
while evaluating the attribute 'assertion' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/nsswitch.nix:79:9:
while evaluating the attribute 'system.nssModules.path' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/nsswitch.nix:60:11:
while evaluating 'makeSearchPathOutput' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:142:5, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/nsswitch.nix:60:18:
while evaluating 'makeSearchPath' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:122:5, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:142:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:123:77, called from undefined position:
while evaluating 'getOutput' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:263:14, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:425:27:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:413:22, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:413:9:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:251:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:414:14:
while evaluating the attribute 'buildInputs' of the derivation 'systemd-243.7' at /nix/store/11170cjgp89vkpgd97mh1694651syxpn-nixos-20.03.2651.0a40a3999eb/nixos/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating 'getOutput' at /nix/store/11170cjgp89vkpgd97mh1694651syxpn-nixos-20.03.2651.0a40a3999eb/nixos/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /nix/store/11170cjgp89vkpgd97mh1694651syxpn-nixos-20.03.2651.0a40a3999eb/nixos/pkgs/stdenv/generic/make-derivation.nix:142:17, called from undefined position:
while evaluating the attribute 'iptables' at /etc/nixos/configuration.nix:49:22:
while evaluating the attribute 'iptables' at /etc/nixos/configuration.nix:49:22:
infinite recursion encountered, at /etc/nixos/configuration.nix:49:22
```
