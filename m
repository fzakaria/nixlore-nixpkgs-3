From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kodi: add Wayland support
Date: Tue, 26 Mar 2019 19:42:05 +0000
Message-ID: <58400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58400
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Kodi has had support (again) for Wayland since v18.0. It would be nice to ship it in NixOS.

I mimicked Firefox for Wayland's attribute path for Kodi with plugins:

- New "plain" Kodi: `kodiPlainWayland`
- `kodiPlainWayland` gets wrapped with plugins into `kodi-wayland`

I'm open to suggestions / discussion, particularly on 2 things:

- The `libxkbcommon` build dependency is specified as `libxkbcommon.dev`, otherwise `kodiPlainWayland` won't build for me (cmake doesn't find xcbcommon), and I don't know why :-/
- Some GNU/Linux distributions ship a mix between `kodi` and `kodi-wayland`: the `/bin/kodi` script already selects the right Kodi to launch if in a Wayland or X11 environment. So if we have a derivation which compiles both `kodi` + `kodiPlainWayland`, and "copy" `${kodiPlainWayland}/lib/kodi/kodi-wayland` into `${kodi}/lib/kodi/`, we should have something that is both native to X11 and Wayland!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58400
base-commit: 9507fa32fcc2ba5874f3c499bdd962c6d30858bd
