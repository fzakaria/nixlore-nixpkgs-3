From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run currently fails to build on NixOS
Date: Tue, 17 Mar 2020 04:44:54 +0000
Message-ID: <82768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82768
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`appimage-run` currently fails to build on NixOS unstable, due to build error. More complete output is:

```bash
building '/nix/store/5skf9pawxqjzvzhbk2pcwj2yfq4wz2z3-nixos-rebuild.drv'...
building Nix...
building the system configuration...
error: attribute 'appimage-exec' missing, at /nix/store/i3a8qpsc117i3sbj0mafnsq8dv730zfp-nixos-20.09pre217261.a2e06fc3423/nixos/pkgs/tools/package-management/appimage-run/default.nix:8:24
(use '--show-trace' to show detailed location information)
```

running with `--show-trace` yielded:

```bash
unpacking channels...
error: while evaluating the attribute 'config' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/nixos/lib/eval-config.nix:58:5:
while evaluating the attribute 'config' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:96:25:
while evaluating 'yieldConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:83:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:82:16:
while evaluating 'mergeModules' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:233:26, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:73:17:
while evaluating 'mergeModules'' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:237:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:234:5:
while evaluating 'flip' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/trivial.nix:138:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:280:6:
while evaluating 'byName' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:260:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:268:21:
while evaluating 'reverseList' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/lists.nix:393:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:73:38:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:167:37, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:68:19:
while evaluating 'filterModules' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:157:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:168:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:161:31, called from undefined position:
while evaluating 'loadModule' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:106:53, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:144:22:
while evaluating 'unifyModuleSyntax' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:172:34, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:109:14:
while evaluating 'applyIfFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:198:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:109:59:
while evaluating 'isFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/trivial.nix:333:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:198:68:
syntax error, unexpected '=', at /data/GitHub/mine/config/NixOS-configs/configuration.nix:219:17
building Nix...
error: while evaluating the attribute 'config' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/nixos/lib/eval-config.nix:58:5:
while evaluating the attribute 'config' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:96:25:
while evaluating 'yieldConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:83:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:82:16:
while evaluating 'mergeModules' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:233:26, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:73:17:
while evaluating 'mergeModules'' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:237:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:234:5:
while evaluating 'flip' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/trivial.nix:138:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:280:6:
while evaluating 'byName' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:260:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:268:21:
while evaluating 'reverseList' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/lists.nix:393:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:73:38:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:167:37, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:68:19:
while evaluating 'filterModules' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:157:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:168:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:161:31, called from undefined position:
while evaluating 'loadModule' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:106:53, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:144:22:
while evaluating 'unifyModuleSyntax' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:172:34, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:109:14:
while evaluating 'applyIfFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:198:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:109:59:
while evaluating 'isFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/trivial.nix:333:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:198:68:
syntax error, unexpected '=', at /data/GitHub/mine/config/NixOS-configs/configuration.nix:219:17
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/nixos/lib/eval-config.nix:58:5:
while evaluating the attribute 'config' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:96:25:
while evaluating 'yieldConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:83:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:82:16:
while evaluating 'mergeModules' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:233:26, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:73:17:
while evaluating 'mergeModules'' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:237:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:234:5:
while evaluating 'flip' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/trivial.nix:138:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:280:6:
while evaluating 'byName' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:260:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:268:21:
while evaluating 'reverseList' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/lists.nix:393:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:73:38:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:167:37, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:68:19:
while evaluating 'filterModules' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:157:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:168:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:161:31, called from undefined position:
while evaluating 'loadModule' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:106:53, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:144:22:
while evaluating 'unifyModuleSyntax' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:172:34, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:109:14:
while evaluating 'applyIfFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:198:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:109:59:
while evaluating 'isFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/trivial.nix:333:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:198:68:
syntax error, unexpected '=', at /data/GitHub/mine/config/NixOS-configs/configuration.nix:219:17
```

**To Reproduce**
Steps to reproduce the behaviour:
1. Add, under users.extraUsers.username:
```bash
     packages = [
      (pkgs.appimage-run.override {
        extraPkgs = p: with p; [ harfbuzz mono fuse ];
      })
      ];
```
in /etc/nixos/configuration.nix. 
2. Switch to using the nixos-unstable channel.
3. Run `nixos-rebuild switch --upgrade`
Then this error should occur.

**Expected behaviour**
For `nixos-rebuild switch --upgrade` to run successfully and for appimage-run to then be installed and ready to be used.

**Metadata**
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 20.09pre216896.0729b8c55e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(fusion809): `"nixos-20.09pre217261.a2e06fc3423, nixos-unstable-20.09pre217261.a2e06fc3423"`
 - channels(root): `"nixos-20.09pre217261.a2e06fc3423, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos-unstable`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82768
