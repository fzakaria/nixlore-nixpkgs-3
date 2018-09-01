From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Invalid integer '4294967295'" prevents installation of latest NixOS unstable ISO on i686
Date: Sat, 01 Sep 2018 12:29:36 +0000
Message-ID: <45902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45902
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `nixos-install` on a fresh boot of NixOS unstable on my 32-bit machine, it quickly errors out with the error `Invalid integer '4294967295'`.

Full trace:

```
[root@nixos:~]# nixos-install
building the configuration in /mnt/etc/nixos/configuration.nix...
GC Warning: Bad initial heap size 100000 - ignoring it.
error: invalid integer '4294967295'
(use '--show-trace' to show detailed location information)

[root@nixos:~]# nixos-install --show-trace
building the configuration in /mnt/etc/nixos/configuration.nix...
GC Warning: Bad initial heap size 100000 - ignoring it.
error: while evaluating the attribute 'config.system.build.toplevel' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/lib/eval-config.nix:53:5:
while evaluating the attribute 'config' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:87:25:
while evaluating 'yieldConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:74:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:73:16:
while evaluating 'mergeModules' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:190:26, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:64:17:
while evaluating 'mergeModules'' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:194:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:191:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:230:9:
while evaluating 'reverseList' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:316:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:64:38:
while evaluating 'filterModules' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:93:31, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:64:51:
while evaluating 'closeModules' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:101:27, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:62:16:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:95:29, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:103:50, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:95:32:
while evaluating 'unifyModuleSyntax' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:118:34, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:109:11:
while evaluating 'applyIfFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:144:29, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:109:39:
while evaluating 'isFunction' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:221:16, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:144:68:
invalid integer '4294967295'
```

### Steps to reproduce

- Downloaded https://releases.nixos.org/nixos/unstable/nixos-18.09pre150708.083220867c7/nixos-minimal-18.09pre150708.083220867c7-i686-linux.iso
- Booted, ran `nixos-generate-config --root /mnt` with no issues
- `nixos-install` fails (with basically nothing changed from the generated config)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
GC Warning: Bad initial heap size 100000 - ignoring it.
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/v14p8b9chdwwn41w086c0yfx0b1mrp1a-bash-interactive-4.4-p23-dev
copying path '/nix/store/v14p8b9chdwwn41w086c0yfx0b1mrp1a-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
GC Warning: Bad initial heap size 100000 - ignoring it.
 - system: `"i686-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.09pre150708.083220867c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
GC Warning: Bad initial heap size 100000 - ignoring it.
 - version: `nix-env (Nix) 2.0.4`
GC Warning: Bad initial heap size 100000 - ignoring it.
 - channels(root): `"nixos-18.09pre150708.083220867c7"`
GC Warning: Bad initial heap size 100000 - ignoring it.
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

(There's also this weird error with the GC, but I don't think it's actually causing any problems?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45902
