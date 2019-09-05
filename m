From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan-headers: "assertion failed" blocks entire rebuild process
Date: Thu, 05 Sep 2019 16:59:15 +0000
Message-ID: <68154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68154
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Upon attempting to execute the command `nixos-rebuild --switch`, with the update flag or without it, the process is blocked by an invalid assertion in the vulkan-headers expression.

**To Reproduce**
Steps to reproduce the behavior:
1. Switch to `nixos-unstable` branch if you are not using it already
2. From the tracelog, it seems the package that triggers this assertion is `retroarch`, so you should probably try to install it.
3. Run `nixos-rebuild switch`

**Additional context**
The `--show-trace` option outputs this:
```
building Nix...
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-shirona-19.09pre191505.7d5375ebf4c' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:102:5:
while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:68:9:
while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:70:35, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:89:18:
while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:336:9:
while evaluating the option `environment.etc.fish/generated_completions.source':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:368:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:368:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:368:19:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:246:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:369:10:
while evaluating the attribute 'passAsFile' of the derivation 'system_fish-completions' at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'package' of the derivation 'firejail-wrapped-binaries_fish-completions' at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildCommand' of the derivation 'firejail-wrapped-binaries' at /etc/nixos/libs/firejail.nix:9:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /etc/nixos/libs/firejail.nix:18:65, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:234:16:
while evaluating the attribute 'retroarch' at /etc/nixos/packages-common.nix:85:4:
while evaluating the attribute 'buildCommand' of the derivation 'retroarch-1.7.5' at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/pkgs/misc/emulators/retroarch/wrapper.nix:10:3:
while evaluating the attribute 'buildInputs' of the derivation 'retroarch-bare-1.7.5' at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating 'callPackageWith' at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/lib/customisation.nix:108:35, called from /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/pkgs/top-level/all-packages.nix:13989:19:
while evaluating 'makeOverridable' at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/lib/customisation.nix:67:24, called from /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/lib/customisation.nix:112:8:
while evaluating anonymous function at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/pkgs/development/libraries/vulkan-loader/default.nix:1:1, called from /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/lib/customisation.nix:69:12:
assertion failed at /nix/store/p47k35gnrddf1d4c1fhkylxmcqpvdh0x-nixos-19.09pre191505.7d5375ebf4c/nixos/pkgs/development/libraries/vulkan-loader/default.nix:8:1
```
The marked line asserts that the `vulkan-loader` version is the same as the `vulkan-headers` version. I assume this is merely a temporary issue, where one of the packages managed to compile in Hydra and the other was stuck in the older version for some reason, but I don't know. I ran `nix-garbage-collect` as well to see if it was some cache issue, but the problem persists.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.10, NixOS, 19.09pre190978.8d1510abfb5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre191505.7d5375ebf4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68154
