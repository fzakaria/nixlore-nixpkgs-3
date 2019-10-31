From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cawbird: backport gnutls patches fixing TLS connection issues
Date: Thu, 31 Oct 2019 00:47:40 +0000
Message-ID: <72340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72340
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cawbird suffers from [frequent TLS connection issues](https://gitlab.com/gnutls/gnutls/issues/841) due to a gnutls bug. I backported the [fixes for TLS session resumption](https://gitlab.com/gnutls/gnutls/commit/afa6e340c084542ef416afc9aaaa6dd0329f5507) from gnutls master to gnutls-3.6.9 used in our stable branch. Cawbird now uses a vendored, patched gnutls.
I decided *not* to apply these changes to nixpkgs master, as gnutls-3.6.11 containing these fixes is supposed to be released in November 2019 and thus will land in the next stable release anyways.

already includes the backport of #72339

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after): increased by 2965304 Bytes
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72340
base-commit: b2f7db8c4012963b7a2cbfbd856827cb0efd8cfb
