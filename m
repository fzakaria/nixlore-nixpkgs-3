From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] julia: 1.0.3 -> 1.0.4 and 1.1.0 -> 1.1.1
Date: Tue, 20 Aug 2019 17:11:21 +0000
Message-ID: <67099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67099
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Julia stack has not received updates since May, this bring us up to speed. Missing is [v1.2.0](https://discourse.julialang.org/t/julia-v1-2-0-has-been-released/27742) that was just released, but they switched to using [BinaryBuilder.jl](https://github.com/JuliaPackaging/BinaryBuilder.jl) for their dependencies which broke our build scripts – will work on this later to see how this can get integrated idiomatically. I should also consider removing v0.7.0 and v1.1.1 and in a PR at a later stage since they are unmaintained.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rbvermaa (seems to be the most active)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67099
base-commit: 89da4d678d10ef760adf2fd104af1fe6556020c4
