From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sun, 28 Oct 2018 09:59:15 +0000
Message-ID: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fix:
```
unpacking source archive /build/2.8.tar.gz
fixed-output derivation produced path '/nix/store/5ffizfra8bqflflbi985d6y427ndq8a9-source' with sha256 hash '1fy87wvxn7r7jzqapvjisc1iizic3kxqk2lv83giqmw1y4g3s7rl' instead of the expected hash '0n8sjddy00xgh1rvvw968hh72pyslg1gahmzajfc4b3xax87drpi'
repairing outputs of '/nix/store/9h7m55sxcn1ah8fxynkfzk0gxhv31yl6-synctex-missing-header.patch.drv'...
cannot build derivation '/nix/store/inbx3y8s5ni778smbbzszhwpx5jq44jk-tmux-2.8.drv': 1 dependencies couldn't be built
repairing outputs of '/nix/store/0g3ab8b617jcl0qw7xympfnwz2a29rlv-token_store-0.1.2.tar.gz.drv'...
repairing outputs of '/nix/store/yq9kh0w74chi9w8rz97ff9wsd6iy82g9-sysfsutils-2.1.0.tar.gz.drv'...
repairing outputs of '/nix/store/gli61d3b5hykmzii2xsmav2wsj31kr71-system-generators.drv'...
cannot build derivation '/nix/store/3g0iz00kxpb46p96akiagzy5c5851d74-system-path.drv': 1 dependencies couldn't be built
repairing outputs of '/nix/store/d1f7gjdm5axz0ai1ia4f6jg0w9prn9pb-tcl8.6.6-src.tar.gz.drv'...
repairing outputs of '/nix/store/4qgyaa4c2qm599xylak4ms7704ml5ja0-thin-provisioning-tools-0.7.6.drv'...
cannot build derivation '/nix/store/s21w2jrs9p5wl2xijz494c5skzr40rxk-nixos-system-p70-19.03pre157041.64553463956.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s21w2jrs9p5wl2xijz494c5skzr40rxk-nixos-system-p70-19.03pre157041.64553463956.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49327
base-commit: f6aac1cc66c5aa516803fe06e8764a0130ab5ad4
