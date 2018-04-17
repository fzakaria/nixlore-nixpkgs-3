From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keepalived fails silently
Date: Tue, 17 Apr 2018 07:38:06 +0000
Message-ID: <39046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39046
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I left keepalived running (while it generates quite some output), but after a couple of days it fails apparently with a successful exit status.

```
systemctl status keepalived
● keepalived.service - Keepalive Daemon (LVS and VRRP)
   Loaded: loaded (/nix/store/pi8klfbs9iljsxxkpnksmsj6kksqh1p6-unit-keepalived.service/keepalived.service; linked; vendor preset: enabled)
   Active: inactive (dead) since Wed 2018-04-11 12:47:28 CEST; 5 days ago
 Main PID: 16815 (code=exited, status=0/SUCCESS)
    Tasks: 0 (limit: 4915)
   CGroup: /system.slice/keepalived.service

Warning: Journal has been rotated since unit was started. Log output is incomplete or unavailable.
```

### Steps to reproduce

Add non-existing real servers (for example thousands of them to speed up the crashing). (These will generate output.)

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.9.75, NixOS, 17.09.git.2169304 (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39046
