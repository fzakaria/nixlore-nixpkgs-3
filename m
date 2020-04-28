From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Sound Open Firmware support, sof-firmware: init at 1.4.2, update kernel config
Date: Tue, 28 Apr 2020 05:36:12 +0000
Message-ID: <86168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86168
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Trying to get microphone working on X1 Carbon gen7, it requires Sound Open Firmware support, as it looks like all the new Intel machines will require it.

Additionally to updated alsa-lib (#83155), sof firmware files and updated kernel config enables dmic microphone support and sound in general using SOF.

I've tested those changes on kernel versions:
* 5.4.35 buggy, it didn't work, I've tried tweaking configuration.nix following [archwiki](https://wiki.archlinux.org/index.php/Lenovo_ThinkPad_X1_Carbon_(Gen_7)) but it didn't help
* 5.5.19 worked out of box, but there were some unrelated Intel DRI issues
* 5.6.7 worked out of box, for now no issues

SOF kernel support is available from 5.2, but I suggest we leave it enabled from 5.5, `dmesg` looks scary in later versions.

Archlinux also enabled SOF in their default kernel [config](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config?h=packages/linux#n6955)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86168
base-commit: 2874eebfd27731a8ceef3856be35338affd32eaa
