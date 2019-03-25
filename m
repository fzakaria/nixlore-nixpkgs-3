From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jadx: init at 0.9.0
Date: Mon, 25 Mar 2019 01:02:54 +0000
Message-ID: <58232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
jadx is a Java decompiler which is more modern than the current jd-gui and supports Android. It's an important part of my, and many other people's ,Android and Java reverse engineering toolkit

###### Things done

Create the new jadx package. If you would like me to replace occurrences of 'jadx-bin' with jadx or vice versa, I can do so.

I made this package the existing binaries and scripts, as there are some rather annoying requirements about specific JARs to load into the classpath and variables to accept for compatibility. Additionally, I could not make a binary package because I had problems getting gradle to cache the compiler plugins necessary for build (using the same format as the jd-gui package). I could do this with an output sha256 on the main derivation and keep gradle in online mode, but that still seems very shady.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58232
base-commit: a8d0049b7be81d64f54f47e322750951f1c8fcb4
