From: "roconnor-blockstream" <roconnor-blockstream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compcert: adding clightgen to the build
Date: Wed, 01 Feb 2017 00:12:48 +0000
Message-ID: <22330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22330
X-GitHub-Login: roconnor-blockstream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clightgen is a tool for coverting C to C-light.
This patch enable the build of this tool which is added to $out/bin/.

###### Motivation for this change
clightgen is a tool required for using VST <http://vst.cs.princeton.edu/>

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22330
base-commit: 3b26c2f465c35019a4ab3f35a2c0f6584bd18727
