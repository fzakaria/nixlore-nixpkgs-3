From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/smokeping: replace smokeping.fcgi with a symlink
Date: Mon, 14 Oct 2019 19:25:19 +0000
Message-ID: <71137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71137
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes a regression from bb649d96b038ab2c567439987bc182f6797bae5a.
There were permission problems, when the preStart script tried to copy the smokeping.fcgi file over the old file.
```
834fi85dzixkalmk383gp0v9ps6rd4gy-unit-script-smokeping-pre-start[1545]: cp: cannot create regular file '/var/lib/smokeping/smokeping.fcgi': Permission denied
```
###### Things done

As I don't see any reason why `smokeping.fcgi` should be writable, I replaced it with a symlink from `/nix/store`.

**Warning**: If you experience this problem, applying this patch and rebuilding your system is not enough:
- You need to manually remove the old file with higher privileges than `smokeping` user has.
- I also needed to restart `thttpd.service`.

This needs to be **backported** to `nixos-19.09`.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @cransom as they introduced the module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71137
base-commit: 67effde499ffb60da484ebbbd643c6dc69f8eb77
