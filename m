From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fprintd` looks for configuration file in strange location
Date: Sun, 26 May 2019 12:56:40 +0000
Message-ID: <62083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62083
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After fixing https://github.com/NixOS/nixpkgs/issues/62082
```
● fprintd.service - Fingerprint Authentication Daemon
   Loaded: loaded (/nix/store/5d1hb5s4xqz7ylz5bm7z7r805mvg4zpa-fprintd-0.8.1/lib/systemd/system/fprintd.service; linked; vendor preset: enabled)
   Active: inactive (dead)
     Docs: man:fprintd(1)

May 26 13:38:37 clipper systemd[1]: Started Fingerprint Authentication Daemon.
May 26 13:38:37 clipper fprintd[26899]: Could not open fprintd.conf: No such file or directory
May 26 13:39:01 clipper systemd[1]: Stopping Fingerprint Authentication Daemon...
May 26 13:39:01 clipper systemd[1]: Stopped Fingerprint Authentication Daemon.
May 26 13:39:01 clipper systemd[1]: Starting Fingerprint Authentication Daemon...
May 26 13:39:01 clipper systemd[1]: Started Fingerprint Authentication Daemon.
May 26 13:39:01 clipper fprintd[27096]: Could not open fprintd.conf: No such file or directory
May 26 13:42:16 clipper systemd[1]: Starting Fingerprint Authentication Daemon...
May 26 13:42:16 clipper systemd[1]: Started Fingerprint Authentication Daemon.
May 26 13:42:16 clipper fprintd[30658]: Could not open fprintd.conf: No such file or directory
```

Stracing `fprintd` reveals that it is trying to open `${prefix}/etc/fprintd.conf` (yes, literal `${prefix}`) which is nonsense. Looks like somehow `sysconfdir` is misconfigured during the build?

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.45, NixOS, 19.09pre180814.28b4f7b6ace (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(michael): `""`
 - channels(root): `"nixos-19.09pre180814.28b4f7b6ace, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62083
