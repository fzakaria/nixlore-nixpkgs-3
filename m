From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: konsole is slow to start, stats too many icons
Date: Thu, 29 Aug 2019 14:04:11 +0000
Message-ID: <67691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67691
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

konsole is slow to start because it tries to stat ~120K icon files. For some icons, it tries to stat every icon size in every theme.

**To Reproduce**
Steps to reproduce the behavior:
1. Run NixOS master with `services.xserver.desktopManager.xfce4-14.enable = true;` 
2. Run konsole and observe 1 second startup; strace to see way too many stats

I did not test plasma to see if it reproduces there.

**Additional context**

### NixOS master

```
$ /run/current-system/sw/bin/konsole --version
konsole 19.04.1

$ strace /run/current-system/sw/bin/konsole 2>&1 | grep /share/icons/ | wc -l
120065
```

Startup time is ~1s

I also built konsole 18.08.1 (with dependencies left unchanged) and it had the same problem, so it is not a recent regression in konsole itself.

### Ubuntu 19.04

```
$ strace konsole 2>&1 | grep /share/icons/ | wc -l
968
```

Startup time is ~250ms

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.68-hardened, NixOS, 19.09.git.2610a7b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - channels(at): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

cc maintainer @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67691
