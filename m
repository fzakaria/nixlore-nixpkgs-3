From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(WIP)_?= =?utf-8?q?wireguard:_allow_whole-internet_VPN_configuration_(do_not_merge?= =?utf-8?q?)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Wed, 07 Aug 2019 22:21:02 +0000
Message-ID: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mimick wg-quick's fwmark business.

wg-quick enables loose reverse path checking, so we do the same here.

To setup a whole-internet VPN with Wireguard after this commit, on
your "client" peer, add these settings:

    networking.nameservers = [ "4.2.2.2" "4.2.2.3" ];
    networking.wireguard.wg0.fwmark = 51820;
    networking.wireguard.wg0.table = "51820";

and still on your client's configuration, set your "server" peer's
entry to:

    networking.wireguard.wg0.peers = [
      ...
      {
        ...
        allowedIPs = [ "0.0.0.0/0" ];
      }
    ];

On your server, you need:

    boot.kernel.sysctl."net.ipv4.ip_forward" = "1";

and to run (not sure how to best represent it in NixOS config):

    sudo iptables -t nat -A POSTROUTING -j MASQUERADE

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66300
base-commit: 47b551c6a854a049045455f8ab1b8750e7b00625
