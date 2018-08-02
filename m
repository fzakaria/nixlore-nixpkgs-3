From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11 crash at end of nixos-rebuild switch --upgrade
Date: Thu, 02 Aug 2018 10:03:45 +0000
Message-ID: <44344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44344
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Fatal server error:
(EE) Caught signal 6 (Aborted). Server aborting
(EE)
Please consult the The X.Org Foundation support
        at http://wiki.x.org
for help.
```

See [syslog.txt](https://github.com/NixOS/nixpkgs/files/2253026/syslog2.txt) for more informations. 
Maybe related to https://github.com/NixOS/nixpkgs/issues/39791 https://github.com/NixOS/nixpkgs/issues/40218

### Steps to reproduce

1. `nixos-rebuild switch --upgrade`
2. at the end of the rebuild where the services get restartet, my GNOME 3 session crashes and i get to tty1, after some seconds the GDM login screen is visible and i can login again to GNOME

It happens on some upgrades on my Lenovo Thinkpad L470. (my X230 don't have this problem)

Also happens on rollback to a version where it happened.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.03.133004.a1299c9951b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03, nixos-hardware, nixos-unstable-18.09pre143771.a8c71037e04"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44344
