From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wireguard: add peer service to interface dependencies
Date: Fri, 07 Jun 2019 14:40:36 +0000
Message-ID: <62828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62828
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously each oneshot peer service only ran once and was not
restarted together with the interface unit. Because of this,
defined peers were missing after restarting their corresponding
interface unit.

The issue should be easily reproducible:
```
[root@nixos]# wg show wg0
interface: wg0
  public key: <pubkey>
  private key: (hidden)
  listening port: 12345

peer: <peer-pubkey>
  endpoint: <endpoint>
  allowed ips: <allowed-ips>
  latest handshake: 1 second ago
  transfer: 2.25 KiB received, 708 B sent

[root@nixos]# systemctl stop wireguard-wg0.service

[root@nixos]# systemctl start wireguard-wg0.service

[root@nixos]# wg show wg0
interface: wg0
  public key: <pubkey>
  private key: (hidden)
  listening port: 12345
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
/cc @grahamc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62828
base-commit: c40752213951d4fb1cac559242142d682fba5fda
