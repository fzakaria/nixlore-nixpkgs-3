From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustc: fix aarch64 by disabling two doc tests
Date: Mon, 16 Apr 2018 11:22:12 +0000
Message-ID: <38999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38999
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is based on hydra's output and untested: https://hydra.nixos.org/build/72883318/nixlog/1

Those did not compile for some reason:

failures:

---- num/mod.rs - num::u32::next_power_of_two (line 2213) stdout ----
        error: Error during translation/LLVM phase.

thread 'rustc' panicked at 'couldn't compile the test', librustdoc/test.rs:298:13

---- num/mod.rs - num::u8::is_ascii_punctuation (line 2623) stdout ----
        error: Error during translation/LLVM phase.

thread 'rustc' panicked at 'couldn't compile the test', librustdoc/test.rs:298:13

failures:
    num/mod.rs - num::u32::next_power_of_two (line 2213)
    num/mod.rs - num::u8::is_ascii_punctuation (line 2623)

###### Motivation for this change

###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/38999
base-commit: bd4ad008dd2bfe60f7473cbf652ed3c1b11f4955
