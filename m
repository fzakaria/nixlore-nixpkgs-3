From: "redfish64" <redfish64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] android-studio: added libGL as a dependency
Date: Sat, 30 Jun 2018 07:17:34 +0000
Message-ID: <42806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42806
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, when starting an android emulator in some cases results in the
cryptic, "KVM is required to run this AVD. Unknown Error"

Fixes #41703

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)

[tim@yellowhat:/tmp]$ nix path-info -S /nix/store/4w909w03cins88cqakrfcym01x18sq6s-android-studio-3.1.3.0
/nix/store/4w909w03cins88cqakrfcym01x18sq6s-android-studio-3.1.3.0	 2031010152

[tim@yellowhat:/tmp]$ nix path-info -S /nix/store/4im0dc58zpy4av98ydcylvjaxbsxmmjg-android-studio-3.1.3.0
/nix/store/4im0dc58zpy4av98ydcylvjaxbsxmmjg-android-studio-3.1.3.0	 2031011264

- [x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42806
base-commit: fff2d7c8d14a11626dab830649b5e81b0569fafc
