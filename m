From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Sat, 17 Jun 2017 22:56:10 +0000
Message-ID: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Meshlab 2016.12 is significantly improved vs Meshlab 1.3.3.

Apparently we need way less patches here than Arch Linux to make things compile; I haven't yet found something that breaks without them.

Not all contents of the `QMAKE_FLAGS` may be needed, but I stuck close to the ones given in https://github.com/cnr-isti-vclab/meshlab/pull/68#issuecomment-292308094. If somebody wants to make the effort and find which ones are truly not needed, I'd welcome it.

Note for non-NixOS users (for example, when you run nix on Ubuntu or Debian), you need to use `LD_PRELOAD` or `LD_LIBRARY_PATH` so that your system `libGL.so.1` can be found.
For example, on my Nvidia system I use this to run: `nix-shell --pure -p meshlab --run 'LD_LIBRARY_PATH=/usr/lib/nvidia-375 meshlab'`.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26680
base-commit: 8537cf0f818a95073e93ac755e9fa17c30982caa
