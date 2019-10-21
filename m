From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbus: enable building with musl
Date: Mon, 21 Oct 2019 17:14:43 +0000
Message-ID: <71560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71560
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building dbus with musl, it must not take systemd as a buildInput, because systemd is not able to be built with musl.

###### Motivation for this change

This is from https://github.com/nh2/static-haskell-nix/issues/50.  In that issue, I was trying to get `vte` built using `pkgsMusl`.  `vte` transitively depends on `dbus`, which can't be built with a `systemd` dependency, since `systemd` can't be compiled with musl.

In order to check this you can run the following command:
```console
$ nix-build -A pkgsMusl.dbus
...
/nix/store/g9hs0syglgv1f9cgmv1naqrx4vsqzm3x-dbus-1.12.16
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`) _they all seem to at least run somewhat_
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nh2 @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71560
base-commit: 016a8b6f5cca3537bd1448789eb7458f615b3429
