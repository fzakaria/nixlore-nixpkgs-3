From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups: enable compiling with musl
Date: Mon, 21 Oct 2019 19:17:48 +0000
Message-ID: <71575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71575
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enables `cups` to be able to be compiled with `pkgsMusl`.

`cups` can't depend on `systemd` when being compiled with `pkgsMusl`, because it is not possible to build `systemd` with `pkgsMusl`.

###### Motivation for this change

This is for https://github.com/nh2/static-haskell-nix/issues/50.  I'd like to get GTK compiling with `pkgsMusl`, and GTK has a dependency on `cups`.

This can be tested like the following:
```console
$ nix-build -A pkgsMusl.cups
...
/nix/store/mw3v16g8qbyr10dwz18krpssilpap67c-cups-2.2.12
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nh2 @domenkozar @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71575
base-commit: 33cb21574be025f7782faf7315c6647025e02c39
