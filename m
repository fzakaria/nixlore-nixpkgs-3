From: "pirboazo" <pirboazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvpn: update-resolve-conf.sh not found
Date: Wed, 20 Nov 2019 17:02:21 +0000
Message-ID: <73822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73822
X-GitHub-Login: pirboazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The script update-resolv-conf is not in the path /etc/openvpn 

**To Reproduce**
Steps to reproduce the behavior:
1. install openvpn
2. install  update-resolv-conf
3 .launch openvpn openvpn.config

trace : 

> openvpn fr.protonvpn.com.udp.ovpn
> Options error: --up script fails with '/etc/openvpn/update-resolv-conf': No such file or directory (errno=2)
> Options error: Please correct this error.
> Use --help for more information.
> 

The config file include the pass on the script as it is
 describe in https://github.com/alfredopalhares/openvpn-update-resolv-conf and in the script
```
up /etc/openvpn/update-resolv-conf
down /etc/openvpn/update-resolv-conf
```

This is the standard location .

I can't modify because i have no path on this.

> [root@nixos-1909:~]# which update-resolv-conf
> which: no update-resolv-conf in (/root/bin:/run/wrappers/bin:/root/.nix-profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
> 

**Expected behavior**
Have a script in /etc/openvpn

**Additional context**
It will be possible to modify the config file but several service provide many configfile.

**Metadata**
 nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1223.cb2cdab7136 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1223.cb2cdab7136"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73822
