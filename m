From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update the packaged Bazel to 0.3.2, and also make it actually work.
Date: Sun, 09 Oct 2016 04:14:51 +0000
Message-ID: <19380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19380
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I completely rewrote the nix file for the Bazel build tool, which I don't think had ever resulted in an output that could be used to build things, although it at least compiled without error. It is now referring to the latest upstream.

I have manually tested that at least the cc_binary, cc_library, java_binary, and java_library rules work as they should; I don't have toolchains for things like Android or iOS installed here, so I leave it as future work to make sure everything else is usable.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19380
base-commit: 0d59fc1169654fa1f77e17ad73099895af7bba4d
