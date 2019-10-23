From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wireguard: allow setting a readable name for peers
Date: Wed, 23 Oct 2019 01:04:58 +0000
Message-ID: <71737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71737
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Makes the systemd unit names more easily mappable to what peer they correspond to (I don't memorize peer public keys :-) ).
```
stopping the following units: wireguard-wg-peer-1PLQcx\x2beVLgRwN6e7fim53rHQXB7pjIg6okOe2nFoi8\x3d.service, wireguard-wg-peer-aN5nU\x2bdNxgemk2Al9lZvSLyYl4kfrx\x2bfxnOPzgbaemg\x3d.service, wireguard-wg-peer-it4vdCJjH5PlpJjdcg4WIwneDmOfqy5fgM0X7tbOfxw\x3d.service, wireguard-wg-peer-jR5rxDnjobcNpiVP62-LLZpvuwYh3BotSYRdw8CdwFI\x3d.service, wireguard-wg-peer-tC\x2bMMRRM50Y5NkD7DJQny7TNwefdl41-J\x2bjsHHnszVU\x3d.service, wireguard-wg-peer-vllG0namXqtwo2xZ1q-oZ-\x2buGGWFvro3Pam2V3N1eW4\x3d.service
the following new units were started: wireguard-wg-peer-chaos.service, wireguard-wg-peer-duke.service, wireguard-wg-peer-eden.service, wireguard-wg-peer-lowell.service, wireguard-wg-peer-pixel.service, wireguard-wg-peer-yew.service
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71737
base-commit: ded9ac354f1b960b0c8dd73ee5844c5e14382307
