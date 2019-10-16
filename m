From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nftables: iif/oif startup problems
Date: Wed, 16 Oct 2019 11:45:14 +0000
Message-ID: <71227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71227
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading to 19.09 my nftables based firewall wouldn't come up because interfaces were missing. Among these were my networkd based wireguard tunnels, which existed when I logged in. This is a regression from 19.03, probably because the `nftables.service` is started too early.

```
Oct 16 00:49:48 juno systemd[1]: Starting nftables firewall...
Oct 16 00:49:49 juno y5f8j3xifprskgby3k4c85p7v0h5qckh-nftables-check[487]: In file included from /nix/store/a4byfg2v2kpbh587aw50w5a0vz6lnylb-nftables-rules:3:1-69:
Oct 16 00:49:49 juno y5f8j3xifprskgby3k4c85p7v0h5qckh-nftables-check[487]: /nix/store/hq9yd8z7fgx2gmdg1m610c7zvfira58c-nftables-rules:19:19-31: Error: Interface does not exist
Oct 16 00:49:49 juno y5f8j3xifprskgby3k4c85p7v0h5qckh-nftables-check[487]:     iif { "ens3", "wg-ganymede", "wg-io" } meta l4proto { udp, tcp } @th,16,16 53 counter accept
Oct 16 00:49:49 juno y5f8j3xifprskgby3k4c85p7v0h5qckh-nftables-check[487]:                   ^^^^^^^^^^^^^
Oct 16 00:49:49 juno systemd[1]: nftables.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 00:49:49 juno systemd[1]: nftables.service: Failed with result 'exit-code'.
Oct 16 00:49:49 juno systemd[1]: Failed to start nftables firewall.
```

I found that post that describes the issue well:

> Please note that oif is in reality a match on the integer which is the index of the interface 
> inside of the kernel. Userspace is converting the given name to the interface index when the 
> nft rule is evaluated (before being sent to kernel). A consequence of this is that the rule can 
> not be added if the interface does not exist.
>
> An other consequence, is that if the interface is removed and created again, the match will 
> not occur as the index of added interfaces in kernel is monotonically increasing. Thus, oif is a 
> fast filter but it can lead to some issues when dynamic interfaces are used.
>
> It is possible to do a filter on interface name but it has a performance cost because a string 
> match is done instead of an integer match. To do a filter on interface name, one has to use
> oifname:

via https://home.regit.org/netfilter-en/nftables-quick-howto/

So in addition to the unit ordering issue mentioned above unless we restart `nftables.service` each time a new interface appears `oif` and `iif` matching is unreliable.

I migrated to `oifname` and `iifname` for now, which are a bit more expensive, but work reliably.

### Steps to reproduce

1. Use nftables for firewalling
```
{
  networking.nftables = {
    enable = true;
    ruleset = ''
      table inet filter {
        chain input {
          type filter hook input priority 0;
          iif lo accept
          ct state established,related accept
          ip6 protocol icmpv6 accept
          ip protocol icmp accept
          tcp dport ssh ct state new accept

          iif { "ens3", "wg-a", "wg-b" } meta l4proto { udp, tcp } @th,16,16 53 counter accept
        }
      }
    '';
  };
}
```

2. Create wireguard tunnels using systemd-networkd.
3. Reboot
4. The `nftables.service` will be started before the wireguard interfaces exist


## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3, channels(root): "nixos-19.09.809.5000b1478a1, nixos-unstable-19.09pre192418.e19054ab3cd", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71227
