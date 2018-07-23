From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] refind: 0.11.2 -> 0.11.3
Date: Mon, 23 Jul 2018 04:49:25 +0000
Message-ID: <43996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43996
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[New update](https://sourceforge.net/projects/refind/files/0.11.3/), [changes here](https://sourceforge.net/p/refind/code/ci/db1c0d4a77b7b267574be938468d4034e8ae1765/tree/NEWS.txt).

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ❌ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ❌ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ❌ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Test of `bin/` not done as I am unsure how they even acted beforehand.

What was tested was updating my local install of rEFInd on my computers.
```
/nix/store/a40ynmfd0r63n1qasjwnsmm696jc53sg-refind-0.11.2          31488168
/nix/store/4gzw8kwx3dkgndc3yj5999w1gbzyvj7q-refind-0.11.3          30824472
```
`-663696`.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43996
base-commit: 83be1d081b827340670522fcd20bcf3ea10f98bd
