From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban module configuration: Fatal: can't open lock file /run/xtables.lock: Read-only file system
Date: Sun, 03 Jun 2018 17:08:50 +0000
Message-ID: <41422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41422
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The fail2ban service returns:

```
.fail2ban-serve[610]: fail2ban.utils          [610]: ERROR   7fe5847617b0 -- stderr: "Fatal: can't open lock file /run/xtables.lock: Read-only file system"
```

### Steps to reproduce
Open up port 22 to the Internet and wait for someone to attack your machine or just simulate an attack yourself.

```
  services.fail2ban.enable = true;
```
## Expected behaviour:
No fatal messages.

## Technical details

Stable branch, but likely in all NixOS versions.

- system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 18.03.git.03ba84e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41422
