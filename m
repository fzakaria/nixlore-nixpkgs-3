From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] all firejail local includes should look in /etc/firejail
Date: Sat, 26 Oct 2019 03:14:11 +0000
Message-ID: <72004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72004
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Firejail profiles that ship with Firejail are intended to be overridden by files in /etc/firejail, named like /etc/firejail/chromium.local.  NixOS needs to jump through some extra hoops, since the base profiles end up in /nix/store, but user profiles go in /etc/firejail.

This updates the regex written by @peterhoeg  in https://github.com/NixOS/nixpkgs/commit/04bbb2ab6b7faf595e60fedc4da2cd5010d0d616 to match all included .local files, not only `/firejail/.*.local`

The firejail package does not have any .local files, so it should be
safe to replace all these includes with the absolute path /etc/firejail/*.local.

For reference, I'm adding this local config: https://github.com/bergey/dotfiles/commit/c1b69c9954d8e9c995f5d120f3b1b66b28b7d7b9

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72004
base-commit: 112436afc3a3a751a6e9500c08d321d2b910a3d2
