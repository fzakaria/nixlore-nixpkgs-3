From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] futhark: stop wrapping the executable
Date: Wed, 15 Apr 2020 16:07:29 +0000
Message-ID: <85308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85308
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While I'm sympathetic to the idea, wrapping `futhark` to make OpenCL available is not a good idea, for two reasons:

1. Futhark's main use case is not to generate an executable, but rather to generate C code that is then compiled by the user and linked with other application code.

2. Futhark has many more backends than just C+OpenCL.  It also has C+CUDA, Python+OpenCL, and C#+OpenCL.  These are not addressed by the wrapper, and addressing them would require a huge number of dependencies, including one that is non-free.

Since any nontrivial use of Futhark with Nix will anyway require the user to make some other compilers and libraries available in their environment, this wrapping is not useful.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85308
base-commit: 5ba7a1e2c19dde82450b632a650eaa0dab4a131e
