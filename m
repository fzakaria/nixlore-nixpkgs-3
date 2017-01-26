From: "lesscodeless" <lesscodeless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container circumventing read-only bind mount
Date: Thu, 26 Jan 2017 10:29:30 +0000
Message-ID: <22170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22170
X-GitHub-Login: lesscodeless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Read-only bind mounts (setup by the host) are writable in the container.


### Steps to reproduce
```
$ su -
$ nixos-container create test
$ nixos-container start test
$ mkdir src /var/lib/cointainers/test/root/dst
$ mount bind src/ /var/lib/cointainers/test/root/dst
$ mount -o remount,ro,bind /var/lib/cointainers/test/root/dst/
$ touch /var/lib/cointainers/test/root/dst/aoeu
touch: cannot touch '/var/lib/containers/test/root/dst/aoeu': Read-only file system

$ # All is well and good, but then...
$ nixos-container root-login test
$ touch dst/aoeu
$ echo $?
0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22170
