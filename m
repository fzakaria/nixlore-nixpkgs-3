From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:13:39 +0000
Message-ID: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fully building Rust from source instead of starting with a binary download.
Resolves #72606.

###### Things done

* Added mrustc, a small compiler written in C++
* Compile Rust 1.29 with mrustc (this is the latest version that mrustc can compile)
* Add Rust 1.30.2,  to 1.41.0, as each version 1.n is required to build version 1.(n+1)
* Change the 1.42 derivation to build from the previous 1.41 derivation instead of rustc-binary

###### Discussion

I am not sure this is something you want in Nixpkgs; as it significantly increases the resources needed to build the latest Rust version.
The initial build of Rust 1.29 (by mrustc) requires 2.5GB in /build and 15GB of RAM and takes about 30 minutes on a modern x86 machine. Each subsequent build of Rust (by rustc) takes about 15 minutes.
Most of the build time (especially the first one) is spent in a single compilation unit, which is `src/librustc/lib.rs`, so it is not very parallel.

It also requires LLVM 7 and 8 for older Rust version, in addition to LLVM 9 for the current version. (Although all versions should support LLVM 7, if you want to reduce this.)

###### Tests

I tested building on x86_64 and master. I'm currently building the chain on x86_64 + staging but it's looking good so far (I'll update this text when it's done).
I'm also trying to test on aarch64, but it's taking forever as my test machine only has 4GB of RAM.

###### Checklist

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85542
base-commit: a02745cd79040633dd79f10ed45ee73afe334856
