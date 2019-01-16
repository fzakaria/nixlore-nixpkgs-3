From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm7: patch to fix PR39427
Date: Wed, 16 Jan 2019 23:03:12 +0000
Message-ID: <54122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54122
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See linked issue for discussion,
but key bits:

* rustc breaks without this
* fix changes ABI, may become 7.1.0

My "day-job" project broke with LLVM 7
until I found my way to this, d'oh!

I don't think we need to worry about
ABI the same way the folks on the issue do.

(and aligning with GCC ABI is much more important
than ABI-compat with previous LLVM major)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

BTW debugging this is kinda neat in a painful way,
as the value --without any writes or instructions--
appears to corrupt itself when passed as an argument.
(it doesn't change but your debugger might say it does!)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54122
base-commit: cabe7d650613f1617988eb7750b8eca336181b81
