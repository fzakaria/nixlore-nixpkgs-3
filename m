From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] Mkaito/bump elixir
Date: Thu, 21 Feb 2019 16:06:56 +0000
Message-ID: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Get Elixir 1.8
###### Things done
Cherry picked 4345715025d618689edeb66dfa1f33557d426a20 and 2407326fd91ee5fe36e7238f390f826e14e51ab2 from upstream.
```
~/dev/serokell/nixpkgs mkaito/bump-elixir 40s
❯ nix-build -A elixir_1_8
.........
/nix/store/8fi57w029ds7yrmc7vipkx9m63hny1dm-elixir-1.8.1

~/dev/serokell/nixpkgs mkaito/bump-elixir 40s
❯ result/bin/elixir --version
Erlang/OTP 20 [erts-9.3.3.3] [source] [64-bit] [smp:16:16] [ds:16:16:10] [async-threads:10] [hipe] [kernel-poll:false]

Elixir 1.8.1 (compiled with Erlang/OTP 20)
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56157
base-commit: 8ef1e4186f38ba66037dd4406a9b549c1c479a39
