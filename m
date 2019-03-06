From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage-2-init: directory contains user files. Symlinking may fail.
Date: Wed, 06 Mar 2019 01:25:18 +0000
Message-ID: <56932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56932
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Recently I've got `Symlinking may file` warning at `stage 2`

```
[wizzup@ ~]$ dmesg | grep etc | grep fail
[    9.828785] stage-2-init: /etc/cups directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[    9.843423] stage-2-init: /etc/fonts directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[    9.904143] stage-2-init: /etc/kbd directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.466034] stage-2-init: /etc/terminfo directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.488041] stage-2-init: /etc/dbus-1 directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.580033] stage-2-init: /etc/zoneinfo directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.715797] stage-2-init: /etc/profiles/per-user/wizzup directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.764449] stage-2-init: /etc/systemd/system directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.768595] stage-2-init: /etc/systemd/system-generators directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.792518] stage-2-init: /etc/systemd/user directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
[   10.884702] stage-2-init: /etc/udev/rules.d directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
```

I don't remembering making any file at `/etc`, and my user doesn't even have permission to do

```
[wizzup@ ~]$ touch /etc/test
touch: cannot touch '/etc/test': Permission denied
```
There is no noticeably error or anything other than warning at `stage-2` boot screen but I have some question.

1. Any idea how to investigate more?
2. Should a normal system have empty `/etc` at `stage-1`?
3. Is there any way to get a working shell before `stage-2` begin so that I can check ?
4. If I boot from usb-stick and mound the disk, am I expect to see empty `/etc`

I failed to find any information about NixOS boot stages in the [manual](https://nixos.org/nixos/manual/) that I can use to lean more about my case, any additional recommendation would be appreciated.

### Steps to reproduce

Don't sure if it would reproducible but in my case warning are popup on every boot.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 19.09pre170705.1233c8d9e9b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre170705.1233c8d9e9b"`
 - channels(wizzup): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56932
