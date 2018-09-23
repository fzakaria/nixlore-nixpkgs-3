From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 08:35:11 +0000
Message-ID: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Pull in the Debian patches for AArch64 support, and a bonus patch for reproducible builds while we're at it.

I don't have an AArch64 host to test on, so I'd appreciate someone poking @GrahamcOfBorg for me :smiley:  I _think_ this should work, though, according to the [failures in the build log](https://hydra.nixos.org/build/80736872/nixlog/1).

/cc ZHF #45960

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @knedlsepp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47209
base-commit: ccd2862130a4c2a5bad2b928fdb348de1e471d34
