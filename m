From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enlightenment: module uses import-from-derivation
Date: Tue, 12 May 2020 16:33:22 +0000
Message-ID: <87678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87678
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Enlightenment derivation [patches the build](https://github.com/NixOS/nixpkgs/blob/11f49fb94d39ea4548d019542b0d7739d7019789/pkgs/desktops/enlightenment/enlightenment.suid-exes.patch) to symlink paths in the store into `/run/wrappers/bin` and generate a NixOS configuration file with `security.wrappers` configuration, and then [uses import-from-derivation](https://github.com/NixOS/nixpkgs/blob/11f49fb94d39ea4548d019542b0d7739d7019789/nixos/modules/services/x11/desktop-managers/enlightenment.nix#L70) to pull it into the system configuration. This is not a great idea for a bunch of reasons, but the most relevant one right now is that the newly-added test from #86519 doesn't work on Hydra (see https://github.com/NixOS/nixpkgs/issues/87592#issuecomment-627391267).

There are only five wrappers in the generated file:

```
"enlightenment_backlight.orig".source = "/nix/store/s84q2hf44n3g5qmw4n18cy7gfpp4fim2-enlightenment-0.23.1/lib/enlightenment/utils/enlightenment_backlight.orig";
"enlightenment_sys.orig".source = "/nix/store/s84q2hf44n3g5qmw4n18cy7gfpp4fim2-enlightenment-0.23.1/lib/enlightenment/utils/enlightenment_sys.orig";
"enlightenment_ckpasswd.orig".source = "/nix/store/s84q2hf44n3g5qmw4n18cy7gfpp4fim2-enlightenment-0.23.1/lib/enlightenment/utils/enlightenment_ckpasswd.orig";
"freqset.orig".source = "/nix/store/s84q2hf44n3g5qmw4n18cy7gfpp4fim2-enlightenment-0.23.1/lib/enlightenment/modules/cpufreq/linux-gnu-x86_64-0.23.1/freqset.orig";
"cpuclock_sysfs.orig".source = "/nix/store/s84q2hf44n3g5qmw4n18cy7gfpp4fim2-enlightenment-0.23.1/lib/enlightenment/modules/sysinfo/linux-gnu-x86_64-0.23.1/cpuclock_sysfs.orig";
```

so I think that the best approach is to hardcode these in the NixOS module in the standard way and remove the setuid install script entirely. Unfortunately, the paths to these binaries are [hardcoded in other Enlightenment binaries](https://github.com/NixOS/nixpkgs/blob/11f49fb94d39ea4548d019542b0d7739d7019789/pkgs/desktops/enlightenment/enlightenment.nix#L50-L63), so we can't simply install the wrappers in PATH and have everything work out; the Enlightenment build system or source code will need to be patched to look for these helper binaries in `/run/wrappers/bin` instead, which is where my expertise runs out.

(All that said, I really wonder if we should be installing 5 setuid binaries for a desktop environment like this; does Enlightenment have no support for polkit/logind/...?)

cc @romildo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87678
