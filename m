From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Allow plugins to work for Finch (CLI Pidgin)
Date: Thu, 12 May 2016 00:29:30 +0000
Message-ID: <15398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15398
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

First commit wraps the `finch` binary the same way the `pidgin` one is so it can find the libpurple plugin directory, allowing it to use libpurple plugins. 

Second commit changes pidgin-opensteamworks to output its plugin to the general libpurple directory instead of the pidgin one, as pidgin-opensteamworks is actually a general libpurple plugin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15398
base-commit: 44a6a5ed342e7d70f2efdd053c788b15c39da6a6
