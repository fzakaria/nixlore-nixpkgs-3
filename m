From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild dry-run` should sort by package name, not path
Date: Wed, 30 Mar 2016 20:27:24 +0000
Message-ID: <14324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14324
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Nixpkgs version: 16.09pre78848.9549257
## Describe your issue here

Sorting is not human friendly.
### Expected result

```
these paths will be fetched (143.43 MiB download, 764.16 MiB unpacked):
  /nix/store/11nq2950s3zzxr2bdwlxzswjnf92l59i-cairo-1.14.4
  /nix/store/10lb11qrni7fnavsnmqjw2lz179wlz8d-gnome-themes-standard-3.18.0
  /nix/store/2a4limlnxji756pl16g6ikifbym6lsad-gtk+-2.24.29
  /nix/store/0jfh28gv0kfmd23alq0sm2syg2w7p6b0-gtk+3-3.18.5
  /nix/store/1g54v16mybram5q8wxwbhrs0i1jqvcnj-gtk-traymanager-0.1.6
  /nix/store/375nbc1ccqsqd6ijw6max9xsqh5kkpk9-linux-4.4.6-dev
  /nix/store/210p7x0zzdhj039vfj05jypg5ls1hdgm-NetworkManager-vpnc-gnome-1.0.6
  /nix/store/22691shb8qn1ngjqiyw5mmbsq71kl0za-nixos-manpages
  /nix/store/0637kpq7px8kniav7friwcc7hsqmm3l7-pango-0.13.1.1
  /nix/store/0899izbjnizqs5lfqrd7fyh2w05f0dz9-python2.7-pycairo-1.10.0
  /nix/store/11z579gdckk3mlh3hnk5845vyky3ln71-xorg-server-1.17.4
```
### Actual result

```
these paths will be fetched (143.43 MiB download, 764.16 MiB unpacked):
  /nix/store/0637kpq7px8kniav7friwcc7hsqmm3l7-pango-0.13.1.1
  /nix/store/0899izbjnizqs5lfqrd7fyh2w05f0dz9-python2.7-pycairo-1.10.0
  /nix/store/0jfh28gv0kfmd23alq0sm2syg2w7p6b0-gtk+3-3.18.5
  /nix/store/10lb11qrni7fnavsnmqjw2lz179wlz8d-gnome-themes-standard-3.18.0
  /nix/store/11nq2950s3zzxr2bdwlxzswjnf92l59i-cairo-1.14.4
  /nix/store/11z579gdckk3mlh3hnk5845vyky3ln71-xorg-server-1.17.4
  /nix/store/1g54v16mybram5q8wxwbhrs0i1jqvcnj-gtk-traymanager-0.1.6
  /nix/store/210p7x0zzdhj039vfj05jypg5ls1hdgm-NetworkManager-vpnc-gnome-1.0.6
  /nix/store/22691shb8qn1ngjqiyw5mmbsq71kl0za-nixos-manpages
  /nix/store/2a4limlnxji756pl16g6ikifbym6lsad-gtk+-2.24.29
  /nix/store/375nbc1ccqsqd6ijw6max9xsqh5kkpk9-linux-4.4.6-dev
```
### Steps to reproduce

`nixos-rebuild dry-run`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14324
