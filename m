From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 10:19:24 +0000
Message-ID: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This allows overlays to be specified as a file containing a list of overlays in two ways:
- `<nixpkgs-overlays>` can point to a file.
- `~/.confix/nixpkgs/overlays.nix` can be used.

This enables two use-cases which have bothered me (and several other people on IRC):
- It allows you to specify overlays for Nixpkgs with an explicit order. Currently you can do this on NixOS with the `nixpkgs.overlays` option, but Nixpkgs has to use the directory method, which cedes control over what order the overlays are applied in.
- It allows you to conveniently share an overlays specification between a NixOS system configuration and user nixpkgs, by both importing a file as `nixpkgs.overlays` and symlinking it to `~/.config/nixpkgs/overlays.nix`. Currently NixOS uses an explicit list and Nixpkgs uses a directory, which is annoying. (You can use `NIX_PATH`, but I prefer doing it more explicitly.)
    - This is the same approach that you can use for `config.nix`, which makes things nice and consistent.

Based on https://github.com/NixOS/nixpkgs/pull/28082 for documentation.

@nbp

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28228
base-commit: 19a5e00985304c2e10295e6c421a1995b0907b0a
