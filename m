From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manual.xml:115: element xref: validity error : IDREF attribute linkend references an unknown ID "ex-option-declaration-eot-backend-sddm"
Date: Sat, 11 Feb 2017 02:53:08 +0000
Message-ID: <22645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22645
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

current master don't build.

### Steps to reproduce

1. `nixos-rebuild switch -I ~` (have nixpkgs master checket out in /root/)

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/0j6sdray0mm0rw8r4w27347yp2yh5bks-unit-caddy.service.drv
  /nix/store/2s0vqjfz397zjrn297p4vy3ppqkfymd8-nixos-version.drv
  /nix/store/h2lwprjf93f1rli9rvppsdcp46bxm53w-nixos-manual.drv
  /nix/store/dz18j5hrhpb4fghs70s3c4chq6vwai5n-nixos-help.drv
  /nix/store/6fqxlq41wgkzq3f0nxk2gw415gaax6yk-system-path.drv
  /nix/store/90y5vs3h57ryi60if0c1wn87kp30an8r-grub-config.xml.drv
  /nix/store/gq7j16ngmriwmbp4py5dxvla92xlyajv-xsession.drv
  /nix/store/jc83snqzz8pjp8szkr3wi3s4vfcar2h3-desktops.drv
  /nix/store/941ag2s6h07ygazjgm43x71zadv23zr2-lightdm.conf.drv
  /nix/store/ad62f0a0xxj8nd2pqiwp87vyca63g41j-dbus-conf.drv
  /nix/store/h0s1xq8ba41wd6j2vdarn9f5b5nls69l-unit-dbus.service.drv
  /nix/store/km35dgynhcwysklgn7x9phkbm4i2vbzn-install-grub.sh.drv
  /nix/store/v4qas7f9xf69vdqxwv25gry0nb6i5asj-unit-polkit.service.drv
  /nix/store/j7qjg7z2b14ph41gslixhq5sggkh838a-system-units.drv
  /nix/store/w77wnk1bzdg3hb5pl06gvvr177fkg729-user-units.drv
  /nix/store/whz425h81q5szfn9zj5h0pyzn8r8c9vg-etc-os-release.drv
  /nix/store/xif1nqlq3c6n95bmbl6jbfgh643mq2wn-issue.drv
  /nix/store/pkc2afmgmmx81bn65hm89bzxvnxlyim6-etc.drv
  /nix/store/hk5g42v3fg2hy1ffqqprbscvq7nwyybl-nixos-system-default-17.03.git.5e8499f.drv
these paths will be fetched (2.95 MiB download, 24.14 MiB unpacked):
  /nix/store/zyiddn5qs777r4309942w8d9r1y7jyxh-grub-2.x-2015-11-16
building path(s) ‘/nix/store/400hzndl7l5fackp7b9yc59rnlf7cc7i-etc-os-release’
building path(s) ‘/nix/store/fkcaz5k8yxcv55186kzrmyyfxy6virq5-issue’
building path(s) ‘/nix/store/syj2g02l9gmr8da8988gm5w316kk1kcd-unit-caddy.service’
fetching path ‘/nix/store/zyiddn5qs777r4309942w8d9r1y7jyxh-grub-2.x-2015-11-16’...
building path(s) ‘/nix/store/rra8s2djrnwb61sxikw8hnw7j6qwmck2-nixos-manual’
building path(s) ‘/nix/store/b3fvfglgk70z3xrppbvx9iav78n99rcr-nixos-version’

*** Downloading ‘https://cache.nixos.org/nar/1cdsmnrj9rzr27mycwql57yyx1103kh99lmbypdyngp93d8a9bbc.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/zyiddn5qs777r4309942w8d9r1y7jyxh-grub-2.x-2015-11-16’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 11 3020k   11  351k    0     0   219k      0  0:00:13  0:00:01  0:00:12  219kmanual.xml:115: element xref: validity error : IDREF attribute linkend references an unknown ID "ex-option-declaration-eot-backend-sddm"
manual.xml fails to validate
builder for ‘/nix/store/h2lwprjf93f1rli9rvppsdcp46bxm53w-nixos-manual.drv’ failed with exit code 3
cannot build derivation ‘/nix/store/6fqxlq41wgkzq3f0nxk2gw415gaax6yk-system-path.drv’: 1 dependencies couldn't be built
killing process 10639
cannot build derivation ‘/nix/store/hk5g42v3fg2hy1ffqqprbscvq7nwyybl-nixos-system-default-17.03.git.5e8499f.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hk5g42v3fg2hy1ffqqprbscvq7nwyybl-nixos-system-default-17.03.git.5e8499f.drv’ failed

```

## Technical details

* System: NixOS 17.03.git.5118c50 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03pre100522.01fef3f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22645
