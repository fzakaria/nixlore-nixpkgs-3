From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PowerTop service does not work unless restarted
Date: Sun, 18 Aug 2019 10:28:48 +0000
Message-ID: <66820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66820
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Setting `powerManagement.powertop.enable = true;` does not produce good tunables after system restart.

**To Reproduce**
Steps to reproduce the behavior:
1. set `powerManagement.powertop.enable = true;` in your configuration
2. `sudo nixos-rebuild switch`
3. restart
4. run `sudo powertop` and observe `tunables` tab - most of them are not set
5. manually running `sudo systemctl restart powertop` makes the tunables good again

**Expected behavior**
Having `powerManagement.powertop.enable = true;` set would be enough to have a system boot into a tuned state.

**Metadata**
```
➜ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.9, NixOS, 19.03.173322.67135fbcc5d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(cyryl): `"home-manager-19.03, unstable-19.09pre187587.57d65085125"`
 - channels(root): `"nixos-19.03.173322.67135fbcc5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66820
