From: "bake" <bake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Gitolite: Make directory readable for the group
Date: Sat, 22 Jun 2019 19:59:18 +0000
Message-ID: <63668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63668
X-GitHub-Login: bake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using a frontend like GitWeb or cgit together with Gitolite requires the HTTPD serving the UI and Gitolite sharing a group and [setting UMASK](https://nixos.org/nixos/options.html#services.gitolite.extragitoliterc) to [something like `0027`](https://gitolite.com/gitolite/rc.html#specific-variables). This however does not modify permissions on [Gitolites directory](https://nixos.org/nixos/options.html#services.gitolite.datadir) in which it stores repositories.

Is this usecase common enough to change the permissions by default?

###### Things done

Setting the directory permissions to allow users in the same group as Gitolite to read its directory. This should be enough if it is in an already readable directory like `/var/lib` or `/home`.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63668
base-commit: 92e1376cc3e37ee72f1417df05032556d39853c1
