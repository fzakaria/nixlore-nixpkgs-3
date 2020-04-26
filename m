From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zramSwap.enable doesn't work with nixos-rebuild build-vm
Date: Sun, 26 Apr 2020 14:12:06 +0000
Message-ID: <86061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86061
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have `zramSwap.enable` set to `true`, but zram is not enabled on boot.

I originally reported it in [this discourse thread](https://discourse.nixos.org/t/zramswap-enable-true-does-nothing/6734?u=falsifian); there are some notes there about how I'm able to manually get zram started after boot. The steps below show how to reproduce the issue with `nixos-rebuild build-vm`.

**To Reproduce**
Steps to reproduce the behavior:
1. Check out nixpkgs somewhere. On my computer it's at `~/big/work/nixpkgs`. I have tried this with `master` (commit 5e4abf76) and `release-20.03` (commit c0c339b6).
2. Write a `configuration.nix` file with the below contents. I put mine at `~/tmp/configuration.nix`.
3. `NIX_PATH=nixpkgs=$HOME/big/work/nixpkgs:nixos=$HOME/big/work/nixpkgs NIXOS_CONFIG=$HOME/tmp/configuration.nix nixos-rebuild --no-build-output build-vm`
4. `result/bin/run-nixos-vm`
5. In the vm, log in. Type `free -m`; observe "0 0 0" on the "swap:" line. `ls /dev/zram0` says it does not exist.

configuration.nix

    { ... }:

    {
      users.users = {
        falsifian = {
          password = "falsifian";
          isNormalUser = true;
          extraGroups = [ "wheel" ];
        };
      };
      zramSwap = {
        enable = true;
      };
    }


**Expected behavior**
As documented, I expect `zramSwap.enable` to cause zram swap to be enabled on boot.

**Notify maintainers**
(from git log) @danbst @wmertens 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

     - system: `"x86_64-linux"`
     - host os: `Linux 5.4.33, NixOS, 20.03.1445.95b9c99f6d0 (Markhor)`
     - multi-user?: `yes`
     - sandbox: `yes`
     - version: `nix-env (Nix) 2.3.4`
     - channels(james): `""`
     - channels(root): `"nixos-20.03.1445.95b9c99f6d0"`
     - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86061
