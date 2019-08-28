From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Wed, 28 Aug 2019 01:41:57 +0000
Message-ID: <67598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, if you set `services.dnsmasq.resolveLocalQueries = true;` (the default), then dnsmasq will not only resolve DNS queries for the local system, but it will also make it so that any resolvconf-provided DNS servers are injected into dnsmasq's list of upstream DNS servers.

This behaviour was introduced way back in #3745, but is problematic on several fronts:
- It isn't documented by the option description, at all.
- It probably should not be enabled by default (while potentially useful, using dnsmasq with DHCP-supplied upstreams is not *that* common a use-case).
- It can't be separately configured -- while the user can disable use of the `resolv-file` directive by adding `no-resolv` to `extraConfig`, there is no way to disable reading of the resolvconf-produced `/etc/dnsmasq-conf.conf` file. On my system at least, this file configures dnsmasq to resolve queries for my system's search domain using the DHCP-supplied server.

This PR migrates the functionality to its own, documented, opt-in configuration option. The only downside to this is that it will change the behaviour on existing systems.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] ~macOS~
   - [ ] ~other Linux distributions~
- [ ] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [ ] ~Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`~
- [ ] ~Tested execution of all binary files (usually in `./result/bin/`)~
- [ ] ~Determined the impact on package closure size (by running `nix path-info -S` before and after)~
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67598
base-commit: d177bb791d622718d9bd5f8ca0dc54fc45322060
