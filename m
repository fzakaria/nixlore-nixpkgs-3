From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Tue, 27 Feb 2018 11:15:34 +0000
Message-ID: <35841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor refactoring to set correct options when ipv6 is disabled,
namely:
- Configure DHCP=ipv4
- deactivate linklocal addresses configuration and router advertisment
  listen

In the process, a bug was fixed in the DHCP option declaration which
excpected "v4" or "v6" whereas upstream documentation says it should
be "ipv6" or "ipv4".

Also, improved the system by not generating 99-main if no global options
(networking.useDHCP, defaultGateways, search/domains) are configured,
this prevent breaking interfaces such as tunnels when it is not needed
(otherwise interfaces end up in the "configuring" state, see #30904).

###### Motivation for this change
- Prevents networkd controlled interfaces from hanging in the configuring state when the current network environment is not IPv6 (Issue #30904).
- Fixes configuration token DHCP which should have value "ipv4" or "ipv6" (and not "v4" or "v6") [systemd networkd docs](https://www.freedesktop.org/software/systemd/man/systemd.network.html)
- Remove "99-main" catch-all if it is not required by a global setting (such as `networking.useDHCP`). This prevents networkd from trying to control unspecified interfaces (such as tunnel interfaces) when it is not needed (the 99-main would be empty and apply no configuration).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35841
base-commit: e84a46a169be77abf0578e36a4e6fb00f330f4bc
