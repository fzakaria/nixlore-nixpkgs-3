From: "ryan4729" <ryan4729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 07:45:00 +0000
Message-ID: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a native c compiler, which, and protoc

###### Motivation for this change
Support cross compilation for protobuf3. For this to work we need to:
- ensure a native c compiler is on the PATH (for jsembed)
- ensure a native `which` is on the PATH (for the configure script to find the native c compiler)
- provide a native `protoc` binary as a configure flag (used to generate code at build-time)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (gentoo with nix-2.0.4)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48450
base-commit: 0d7ed1b771600b5fc66ff650dee5a435054a0465
