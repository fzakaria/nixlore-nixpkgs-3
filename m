From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] hardening: fix #18995
Date: Tue, 08 Aug 2017 03:45:49 +0000
Message-ID: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This should (hopefully) fix #18995.

This moves `hardeningLDFlags` to `extraBefore`, so e.g. user supplied `-O` flags should take precedence over the hardening flags. (EDIT: I'm actually not sure how I feel about this; [see commentary below](https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-320921508))

Also, this changes the wrappers such that they now expect a whitelist of hardening flags, instead of (predominately) expecting a blacklist. Instead of taking `$hardeningEnable` and `$hardeningDisable` from the environment, they now use `$NIX_HARDENING_ENABLE` instead. If the user has set `hardeningEnable` and or `hardeningDisable` in a call to `mkDerivation`, we pass along the appropriate `NIX_HARDENING_ENABLE`. `stdenv/setup.sh` now sets `$NIX_HARDENING_ENABLE` to the default enabled hardening flags **_if_** the variable is unset.

This latter change is desirable for a couple reasons:

* Most wrapper configuration in Nix works via environment variables starting with `NIX_`; `hardening{Enable,Disable}` are the exceptions.
* When `gcc` et al are installed system-wide, most users don't realize that they have to explicitely opt out of hardening, which results in plenty of confusion and time lost trying to figure out why/when things are mysteriously broken.

This should provide the same behavior as before, aside from fixing the unintuitive bits mentioned above.

Note that I left a bit of `add-hardening.sh` oddly indented; I wanted to keep the diff readable during review. I'll fix the indentation before we merge.

If it makes sense, I can move the derivation of `$NIX_HARDENING_ENABLE` from Nix to `stdenv/setup.sh`, so that setting `hardening{Enable,Disable}` from Nix in a regular old `derivation` will work just as well as from `mkDerivation` (right now, that'll only happen for the latter). Please let me know how feel about this, either way.

Feel free to ask me any questions, or point out any concerns.

~~I'm still testing this at the moment.~~ This now works as described. See comments below for any open questions.

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28029
base-commit: 9cfeabb3279cb79d87becc11b21da2ae47643f83
