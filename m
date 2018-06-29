From: "denten" <denten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bootloop after corrupt suspend without ability to rollback to prev. gen
Date: Fri, 29 Jun 2018 02:45:50 +0000
Message-ID: <42750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42750
X-GitHub-Login: denten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In changing my configuration.nix I asked systemctl to suspend laptop on low battery (0-5%). Instead, the system began to suspend immediately at 80% battery. Subsequent reboots would resume the suspended image and immediately suspend again. An attempt to roll back the generations on boot would still bring up the corrupt suspend image and suspend again without opportunity for keyboard input. Finally, I managed to boot from livecd and clear suspend image. 

This severely breaks the promise of clean roll backs. I expect selecting any generation but the current should clear suspend image and return to last stable state. To be clear: the issue is not about low batteries. It seems that any severely broken state on resume from suspend is bound to just repeat itself. The rollback mechanism should handle this gracefully in the boot-loader.

### Steps to reproduce
1. add the following code to configuration.nix. Confirmed to work in Arch at /etc/udev/rules.d/99-lowbat.rules:

```
  services.udev.extraRules = ''
       SUBSYSTEM=="power_supply"
       ATTR{status}=="Discharging"
       ATTR{capacity}=="[0-5]"
       RUN+="${pkgs.systemd}/bin/systemctl hibernate"
  '';
```

2. Unplug laptop to trigger the discharging state.


## Technical details
  /nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev
  /nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc
copying path '/nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42750
