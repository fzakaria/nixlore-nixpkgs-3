From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] backblaze-b2: merge wtih b2 and update to 0.4.4
Date: Sun, 06 Mar 2016 17:29:45 +0000
Message-ID: <13716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13716
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS (x86_64)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@kevincox we both added b2 to nixpkgs leading to a duplicate. I have now deleted my package in favor of yours and updated it to 0.4.4. Backblaze added a `setup.py` that's why it's utilizing `buildPythonPackage` now. I hope you are ok with the changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13716
base-commit: 5af4afb36b713dda1502d2f9348dcafedebff99b
