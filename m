From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen service: Forward DNS queries from Xen guests
Date: Thu, 04 May 2017 08:52:46 +0000
Message-ID: <25495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25495
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide the option `forwardDns` in `virtualisation.xen.bridge`, which
enables forwarding of DNS queries to the default resolver, allowing
outside internet access for the xen guests.

###### Motivation for this change

The current setup for `xen-bridge` does not allow the VMs to use external services, as the DNS queries are not forwarded. This PR adds a configuration option that enables forwarding of DNS queries.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25495
base-commit: f2771375222e399d3ec628ebd59e2dac501d7e4b
