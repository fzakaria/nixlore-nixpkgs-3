From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: $out/lib/udev/vdev_id broken PATH
Date: Wed, 06 Jun 2018 19:32:29 +0000
Message-ID: <41602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41602
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

vdev_id is a shell script and contains the line
`PATH=/bin:/sbin:/usr/bin:/usr/sbin`
which inhibits cat sed grep awk from being found

### Steps to reproduce

create a vdev_id.conf, then

    $ /nix/store/*-zfs-user-0.7.8/lib/udev/vdev_id -c vdev_id.conf -d sdc
    line 380: awk: command not found
    line 384: awk: command not found
    line 323: grep: command not found
    line 150: awk: command not found
    line 153: grep: command not found


## Technical details

 - system: `"x86_64-linux"`                                                                                                                                                                                        
 - host os: `Linux 4.14.47, NixOS, 18.03.132610.49a6964a425 (Impala)`                                                                                                                                              
 - multi-user?: `yes`                                                                                                                                                                                              
 - sandbox: `no`                                                                                                                                                                                                   
 - version: `nix-env (Nix) 2.0.2`                                                                                                                                                                                  
 - channels(root): `"nixos-18.03.132610.49a6964a425"`                                                                                                                                                              
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41602
