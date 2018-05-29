From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/firewall: per-interface port options
Date: Tue, 29 May 2018 19:12:15 +0000
Message-ID: <41222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds a way to have different open ports on different interfaces with rules like:
```nix
  networking.firewall.interfaces = {
    "${eth}" = {
      allowedTCPPorts = [ 22 80 443 9418 ];
      allowedUDPPorts = [ 53 ];
    };
    "${veth}" = {
      allowedUDPPorts = [ 547 ];
      allowedTCPPorts = [ 8118 ];
    };
    "${deth}".allowedTCPPorts = [ 8118 ];   
    "${ieth}".allowedTCPPorts = [ 22 8118 ];
  };
```
As a side effect it will decline rules set via `networking.firewall.allowed...` and so also rules implicility set by services like sshd, which is fine as user wants direct control.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41222
base-commit: 4cd108043ccc75fe2ae363b1bb4068916e95df71
