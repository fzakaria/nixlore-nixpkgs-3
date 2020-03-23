From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/nixpkgs/lib/strings: add stringToValidNixPath
Date: Mon, 23 Mar 2020 15:55:53 +0000
Message-ID: <83223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83223
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is my first time contributing like this to nixpkgs... please be gentle)

###### Motivation for this change
When using tools like `nixpkgs.lib.attrsets.mapAttrsToList`
and trying to build derivations where nix store file names
are to be created, set attributes like `".stack/config.yml"`
are invalid, so `sanitizeNixPath` cleans them up to allow
them to be created in the nix store.

I did not include `-` as a valid character because of [rycee's reasoning here](https://github.com/rycee/home-manager/blob/b9d4f55228befb6ea5b1888a0e472b40776b3cc8/modules/lib/strings.nix#L9-L11).

If no prefix is provided, the string `safePrefix_` is used.

###### Things done
* adds `strings.sanitizeNixPath`
* adds tests for `strings.sanitizeNixPath`

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* * *

I'm not sure how to run the tests locally and could use some help doing that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83223
base-commit: 2a5ef17a6336a2f027a1adf66162b6de8344bb74
