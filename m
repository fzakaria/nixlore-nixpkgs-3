From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clang: fix install on Darwin
Date: Tue, 17 Apr 2018 02:56:34 +0000
Message-ID: <39038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39038
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As of Nix 2.0, building the `user-environment` package on macOS (Darwin) fails because LLVMgold.so is a broken symlink. Fix the issue by not creating the symlink in the first place, since it wouldn't be used on Darwin anyway.

###### Requests for comments

It seems that Nix 2.0's new buildenv implementation breaks with broken symlinks. Where can I find the code for the new buildenv implementation? The buildenv source in this repository (NixOS/nixpkgs) looks like a Perl script, not a compiled binary which I have in `/nix/store/xmi4fylvx4qc79ji9v5q3zfy9vfdy4sv-nix-2.0/libexec/nix/buildenv`.

I think these changes will cause full rebuilds. Should they go on master or staging?

Should I bother with other versions of Clang (e.g. 4.0.1 in `pkgs/development/compilers/llvm/4/default.nix`)? How can I install those with `nix-env -i`?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platforms: `nix-env -i --no-build-output --max-jobs 3 --cores 8 -f . clang`
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)

###### Things to do

- [ ] Test more thoroughly
- [ ] Update other versions of Clang
- [x] Figure out if LLVM's Gold LTO plugin is *supposed* to be built on Darwin
- [ ] Find the change in Nix 2.0 or buildenv which caused the broken symlink to break the build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39038
base-commit: 16b45ec3da52bf91dea8821d34882dd3afa8a38b
