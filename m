From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_mount and systemd-user - (pam_mount.c:477): warning: could not obtain password interactively
Date: Fri, 16 Nov 2018 08:19:24 +0000
Message-ID: <50447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50447
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially fixes #44586, #21314 and obsoletes dc80e99c7741b1bd82bf73827b4e920daa223e73

The problem is, currently pam_mount is being called twice, so it screws things up the 2nd time. It creates many unpleasant side effects, especially when mounting user homes with fuse (encfs/cryfs/gocryptofs).

Example /etc/static/security/pam_mount.conf.xml that doesn't work out of the box:
```xml
<volume user="test_cryfs" fstype="fuse" options="nodev,nosuid,nonempty,allow_other" path="cryfs#/home/cipher/test_cryfs" mountpoint="/home/test_cryfs" />
```
Symptoms include, but are not limited to - lack of dbus env vars when /run/user/UID is present and logs show systemd-user session being started, failure to umount user home upon logout, nixos-rebuild asking for pam_mount password twice.

Here is the culprit:
https://github.com/NixOS/nixpkgs/blob/db0abe98bfa7adad39912edad44743de030f8300/nixos/modules/security/pam.nix#L385-L388
Insert after L385 and before L386:
```
session   [success=1 default=ignore]  pam_succeed_if.so  service = systemd-user quiet
```
and problem solved.

Can someone please perma-fix this little snafu? Took me 3 days to figure it out. I don't know how to properly submit PRs for nixpkgs and besides, there's probably a dedicated maintainer for pam stuff (at least I imagine so).

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50447
