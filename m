From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Fri, 01 Sep 2017 14:16:31 +0000
Message-ID: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The file `/etc/os-release` is an absolute symlink `/etc/os-release -> /etc/static/os-release`, and that is an absolute symlink `/etc/static/os-release -> /nix/store/98dh917436hpwwz141l9fv2qclfscffw-etc-os-release`.  This results in problems when trying to execute a systemd installation / root image via systemd-nspawn, as systemd-nspawn requires `etc/os-release` to be working from outside of the image.

Excerpt from the [os-release manpage](https://www.freedesktop.org/software/systemd/man/os-release.html):

> /etc/os-release should be a relative symlink […]. A relative symlink instead of an absolute symlink is necessary to avoid breaking the link in a chroot or initrd environment such as dracut.

This would be very handy for people like me who wanted to test NixOS and develop their configuration.nix while still using another distribution prior to making the switch.

Related issue: #9884

### Steps to reproduce
Boot a (e.g. live) system that is not NixOS and try to execute NixOS via systemd-nspawn. It will fail because it cannot find `/etc/static/os-release` on the host system. On NixOS hosts, this issue is shadowed as then the host system's `os-release` file is used.

## Technical details

* System: 18.03.git.fafa57d (Impala)
* Nix version: 1.12pre5511_c94f3d55
* Nixpkgs version: 17.03.1606.6bf7904140
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28833
