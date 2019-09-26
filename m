From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] generic-extlinux-compatible: generate build-time and host-time extlinux builders
Date: Thu, 26 Sep 2019 16:00:55 +0000
Message-ID: <69548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69548
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

When cross compiling NixOS one cannot build extlinux bootloaders. This change creates a second script called `installBootLoaderNative` that is able to run on the build platform and does the boot loader install during cross compilation. `installBootLoader` is still done with the host's package set.

###### Things done

Tested both versions by making an image for my BeagleBone green and updating it via NixOps (thus creating a new bootloader entry). Not sure if `installBootLoaderNative` is a good name or not.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc  @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69548
base-commit: a741510cd667e15a039e3adb34060c429716af4a
