From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Sun, 27 May 2018 18:39:51 +0000
Message-ID: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nixpkgs uses the `fetchurl` function quite a lot. That function uses Curl binary which runs inside a build sandbox. This requires the netrc file required to download private resources to be exposed inside of the sandbox. This was mentioned in #41000.

I was interested how viable it would be to use the Nix-builtin fetchurl instead of using the Curl binary.

This PR changes the way `fetchurl` works by using `fetchurl` from Nix by default, but fallback to the Curl variant when arguments are being used that are not supported by the Nix fetchurl.

The original `fetchurl/default.nix` was renamed to `fetchurl/curl.nix`. `fetchurl/default.nix` uses a derivation with `builder = "builtins:fetchurl"`, similar to `fetchurl/boot.nix`. `fetchurl/default.nix` has the same signature as `fetchurl/curl.nix`, but will check for incompatible arguments to see whether it should fallback to `fetchurl/curl.nix`.

Consider this PR a work in progress and a way to gauge interest/motivation/problems/compatiblity.

The problems that I anticipate are:

* Mirror support are not in Nix yet, so quite a lot of `fetchurl` calls fallback to `curl`.
* `NIX_CURL_FLAGS` will be broken for those calls that do use Nix.
* `nix-build` does not show progress of downloads.

###### Things done

- [x] Tested using `nix-build -A nginx` and `nix-build -A mysql`.
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41147
base-commit: 6cd5863060a48b7d0331dd2f69a7cfd43417d4a3
