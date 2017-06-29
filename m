From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix systemd resolved nsswitch loading and clearly state NSS module's dependency on nscd
Date: Thu, 29 Jun 2017 14:28:12 +0000
Message-ID: <26967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26967
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`nss-resolve` fails silently to get loaded when `resolved` is enabled because of a typo.

I spent way too much time investigating the source DNS issue leading to this typo because the first thing I did was *disabling nscd to exclude cashing problems*, therefore the note that nscd is required for any not-included modules to be loaded.

I thought about only adding the dynamic modules only if their respective service like `resolved` *and* `nscd` is enabled to make potential issues more obvious when looking at `/etc/nsswitch.conf` which then would not contain modules that it cannot load, but I'm not sure about that and wanted to discuss it first.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26967
base-commit: 8ca805d02f4390f6d1bf52744a6c30b3d114ebb6
