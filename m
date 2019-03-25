From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassxc: 2.3.4 -> 2.4.0
Date: Mon, 25 Mar 2019 05:40:36 +0000
Message-ID: <58242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58242
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update keepassxc to latest release. Notable changes:

- Deprecated KeePassHttp support has been removed
- Database group synchronization implemented via KeeShare
- Several CLI enhancements

Full changelog available at https://github.com/keepassxreboot/keepassxc/releases/tag/2.4.0

Note: The MacOS build has [changed](https://github.com/keepassxreboot/keepassxc/pull/2165), so `darwin.patch` will need to be updated if it's still necessary. I don't have a MacOS machine at the moment, but I'll try to find one to test with unless someone jumps in here with the necessary changes for the platform.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58242
base-commit: cf8ee4a6a32991c8d2f8a6268a6bd46a05acbe0a
