From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nccl: 2.1.4 -> 2.4.2-1
Date: Wed, 06 Feb 2019 01:12:22 +0000
Message-ID: <55292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55292
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since 2.3, NCCL 2 is released under BSD 3-Clause and can be built from source.

I have defined `nccl_cudatoolkit_9_0`, `9` (currently 9.2) and `10` because these are the builds available at https://developer.nvidia.com/nccl/nccl-download (requires a free nvidia.com account). I have removed `nccl_cudatoolkit_8`, because although NCCL might be buildable with CUDA 8.0, `cudatoolkit_8` is broken in Nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using ~`nix-shell -p nox --run "nox-review wip"`~ nix-review
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

--

/cc @abbradar who has changed the maintainer from @hyphon81 to @mdaiter in 41abde91ce6d77e3f93a1c4ac9b7e538d60d5d09

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55292
base-commit: 7003a2891648b9e4c4002434e24f2ec37dd385a6
