From: "edwintorok" <edwintorok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux 4.19.62 unusable
Date: Mon, 29 Jul 2019 20:03:30 +0000
Message-ID: <65569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65569
X-GitHub-Login: edwintorok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have NixOS automatic upgrades enabled on 19.03. After the 4.19.61 -> 4.19.62 kernel upgrade the system froze few minutes after boot. Reverting to 4.19.61 is very stable again.

**To Reproduce**
Steps to reproduce the behavior:
configuration.nix and hardware-configuration.nix can be found here:
https://gist.github.com/edwintorok/e5ea6ec3718c27dd528ba580e0b80e35
1. sudo nixos-rebuild switch 
2. reboot
3. try using NeoVim in MATE Terminal, the whole system freezes after a few minutes, with some visible corrupted graphics sometimes. Have to reboot via the hardware button.
4. rollback to 4.19.61 by picking it from boot menu
5. running very stable since

**Expected behavior**
The system should not freeze

**Screenshots**
I will try to gather more data via SSH, netconsole etc.

**Additional context**

I created an entry in gcroots to hopefully prevent nix from removing the working configuration the next time it upgrades (I can't easily disable autoupgrades now without also upgrading to the broken kernel):
```
/nix/var/nix/gcroots/works -> /nix/store/jj27kyrx3n6fj09qwfb78qp5ymvk3db5-nixos-system-nixos-19.03.173182.96151a48dd6
```

The system never froze like this ever since I've been using  NixOS (or Ubuntu before it).
The only time I had problems like this with the kernel was when I was testing RC kernels in the past, but this is supposed to be the stable, LTS kernel.
Once I figure out some more details I'll also post on the kernel mailing list, thought to post asap here in case others encounter the same problem.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

On the working setup:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.61-hardened, NixOS, 19.03.173198.aeeb30a3b29 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(edwin): `""`
 - channels(root): `"nixos-19.03.173198.aeeb30a3b29"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
``

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65569
