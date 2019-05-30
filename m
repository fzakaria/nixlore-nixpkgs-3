From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib/make-ext4: bump fudge factor to 96 MiB
Date: Thu, 30 May 2019 16:11:04 +0000
Message-ID: <62262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62262
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`resize2fs` seems to have a block miscalculation bug that requires fudge factor increase from 16 MiB all the way up to ~96 MiB~ 128 MiB.

I'm pretty sure miscalculation bug is specific to Aarch64, since I can build ext4 images that are only 20-30 blocks away on x86-64 just fine, however I'm not entirely sure since I haven't tested it with exact same filesystems.

Issue can be reproduced by running `nix-build https://github.com/transumption/holoportos/archive/6b6497c1fde9c143be16be83948d950670f27d11.tar.gz -A artifacts.installers.holoport-nano`. I can create minimal repro if necessary: that said, the only variable that should affect this behavior is the closure size.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS (both Aarch64 and x86-64)
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62262
base-commit: 19195b212e78326f4308fd71914ce180c7553259
