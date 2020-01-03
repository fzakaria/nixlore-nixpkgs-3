From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireguard-tools: 1.0.20191226 -> 1.0.20200102
Date: Fri, 03 Jan 2020 14:04:03 +0000
Message-ID: <76882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76882
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

version bump: https://lists.zx2c4.com/pipermail/wireguard/2020-January/004819.html

*changes:* 

- buildsystem tweaks (we don't appear to be affected)
- documentation updates
- expanded fuzz testsuite

*tests run:*

- `nix build -f . wireguard`
- `nix build -f . nixosTests.wireguard nixosTests.wireguard-generated nixosTests.systemd-networkd-wireguard`
- `nix build -I . -f nixos/tests/wireguard-namespaces`
- `nix review rev 0bf1e65328626e18e7a487b9899717025980c98c`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @elseym  @ericsagnes  @Mic92  @zx2c4  @globin  @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76882
base-commit: 0fb7ae83ade88abd3af3f6969796909499b2bc2a
