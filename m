From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] virtualbox: discover extension packs at runtime
Date: Mon, 14 Oct 2019 14:32:50 +0000
Message-ID: <71127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, `virtualbox` with extension pack and `virtualbox` without extension pack need to be build separately, because it's just an argument in the same derivation leaving to a different `installPhase`.

As the extension pack is unfree (and unfree isn't built by hydra), this means users with extension pack enabled need to compile `virtualbox` by themselves quite often.

This changes virtualbox to load extension packs from a environment variable `VBOX_EXTPACK_DIR`, so we can build virtualbox once by hydra, and let users of the extension pack just use the wrapper in front of it.

See https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-406095992 for the original idea.

However, this might not work with enabled hardening, as the environment variable will be ignored. To fix it there, we might want to hardcode `vboxExtpackDir` to some imperative location changed during configuration switch, or replace the wrapper with something binary-patching the original virtualbox.

This draft PR is also to get the discussion started.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
cc @ambrop72 @xeji @cdepillabout

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71127
base-commit: f7e558e0cdb3eea6e5ab3f819ed47aac52911184
