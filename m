From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] gcc: Modernize builder
Date: Thu, 07 Dec 2017 07:33:39 +0000
Message-ID: <32403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32403
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Follow up to https://github.com/NixOS/nixpkgs/pull/32361 that actually fixes things.

I rewrote `builder.sh` to, as per usual, be less conditional and treat build, host, and target more independently. I loop through `NIX_BUILD_CC` and `NIX_CC` setting the build and host flags, respectively. The target flags are either copied from the host ones or defined via nix.

[N.B. As there is no `NIX_TARGET_CC`, since we are building it, we cannot be so unconditional here, but with binutils-wrapper (https://github.com/NixOS/nixpkgs/pull/29396) the situation should improve somewhat.

~~TODO should I rebase away the cherry-picked (from master) coreutils fixup commit?~~ yes it will be needed for future such histroical fixes.

###### Things done

https://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk should andn https://hydra.nixos.org/jobset/nixpkgs/ericson2314-old-cross-known-good be no worse than before . This is a bit hard to verify as I kept on changing the git ref that the former tracked, but I'm sure its true.

Maybe should kick off @nixborg for merge commit too.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32403
base-commit: d104321b381ca166fddd6f7df9746f3e1f02b3bb
