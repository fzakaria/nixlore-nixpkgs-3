From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add pkgs.nixos function
Date: Thu, 07 Dec 2017 20:22:43 +0000
Message-ID: <32422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This introduces a new function to streamline the use of NixOS in the context of NixPkgs.
Applications of this function include

 - creating a binary cache using CI for NixOps deployments
 - packages that depend on virtual machine images

This is an area where Nix really shines, so for me and probably others, it was a surprise that a function like this was not available.
Although it's a small addition, it is easily discoverable (`pkgs.nixos<TAB>` in repl) and steers towards using NixOS without using the legacy options in `eval-config.nix`.

The default value for `system` is `pkgs.system`, so in its current state, users on OS X have to pass a `system` value explicitly. I have considered introducing some logic to choose linux x86-64 automatically, but that might do more harm than good. It should be easy enough to pass it explicitly or override the default in an overlay.

###### ~WIP~

- [x] in other PR, implement `config.nixpkgs.externalPkgs` option
- [x] use `externalPkgs` (should fix current ordering mistake)
- [x] ~split into `pkgs.nixos` and `pkgs.nixosNew`~ renamed to `nixos`. `pkgs.nixosNew` doesn't really use `pkgs`, so adds little value and could be confusing
- [x] ~add assertions in `pkgs.nixos` to prevent unintended use of `externalPkgs`~ not feasible at this point. Need to introspect priorities of definitions, which isn't possible now.
- [x] update documentation of ~both~ function~s~
- [x] add to release notes

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Used and tested this in a project ~~Tested execution of all binary files (usually in `./result/bin/`)~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32422
base-commit: fc9ffe790f5f0c3c378b1af25f3a45333145fded
