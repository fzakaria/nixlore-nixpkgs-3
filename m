From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Wed, 01 Aug 2018 16:49:33 +0000
Message-ID: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Importance
Low

## Issue description
`systemctl status teamviewerd.service` returns the non-critical

```
teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
```

A properly configured system knows when it is the first time that the daemon runs in which case it would never try to open the file in the first place. A valid response could also be "you cannot restart something which hasn't been started yet" (although that lacks in usability). The current situation is that it exposes an implementation detail (/run/teamviewerd.pid), which is always undesirable.

This is applicable to other services as well and perhaps it should be solved by the systemd project.

### Steps to reproduce
Unknown, but I think it was just `systemctl restart teamviewer.service`.

## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.git.a1299c9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44307
