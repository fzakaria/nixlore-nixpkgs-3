From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen service: Add the possibility to override configuration of xendomains
Date: Thu, 04 May 2017 08:44:31 +0000
Message-ID: <25494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25494
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the option virtualisation.xen.domain.extraConfig, which
allows overriding options passed to xendomains.

###### Motivation for this change

I found this useful for my own setup, where I wanted to prevent the automatic
saving of VMs on shutdown. This can be done by setting the `XENDOMAINS_SAVE`
environment variable to the empty string in `/etc/default/xendomains`. With this change,
the setting can be configured in `/etc/nix/configuration.nix`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/25494
base-commit: f2771375222e399d3ec628ebd59e2dac501d7e4b
