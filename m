From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Nixpkgs config: NIXPKGS_CONFIG -> <nixpkgs-config>
Date: Sun, 13 Aug 2017 16:14:46 +0000
Message-ID: <28240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28240
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes https://github.com/NixOS/nixpkgs/issues/28085.

- Expand documentation for nixpkgs config in a similar fashion to https://github.com/NixOS/nixpkgs/pull/28082
- Throw an error if potential config files are not files as expected.
- Change `NIXPKGS_CONFIG` to `<nixpkgs-config>` throughout.

I believe this is behaviour preserving except for:
- Anyone who consumes `NIXPKGS_CONFIG` (not clear why you would do this)
- Anyone who separately sets `NIXPKGS_CONFIG`.
- Anyone who clears their `NIX_PATH` on a NixOS system rather than extending it. In particular, users of the `nix.nixPath` option.

Possibly we could make things easier for the second set of people by continuing to honour `NIXPKGS_CONFIG` for a while with a warning, but I'm not sure if it's worth it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/28240
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
