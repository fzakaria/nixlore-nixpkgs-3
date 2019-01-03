From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox image is missing nixos nix-channel
Date: Thu, 03 Jan 2019 10:55:46 +0000
Message-ID: <53296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53296
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Virtualbox image is missing nixos nix-channel.


### Steps to reproduce
1) Download NixOS 18.09.1819.76aafbf4bf4 VirtualBox image.
```
[demo@nixos:~]$ sudo nix-channel --list
[sudo] password for demo: 

[demo@nixos:~]$ nix-channel --list


```


## Technical details

```
[demo@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (20.03 MiB download, 217.86 MiB unpacked):
  /nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev
  /nix/store/9qrxkya37d0ajls3yygy0ry268p805v7-stdenv-linux
  /nix/store/b0yc8vswfzcanhdm6dgmfmdcgjmxvxa0-binutils-2.30
  /nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0
  /nix/store/p3rksdhjr1sr5rvg99vb20cki03ay29g-binutils-wrapper-2.30
  /nix/store/vnqkf6mb6ja0lrfb9frvhnlr3pfs2sfr-expand-response-params
copying path '/nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b0yc8vswfzcanhdm6dgmfmdcgjmxvxa0-binutils-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/vnqkf6mb6ja0lrfb9frvhnlr3pfs2sfr-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/p3rksdhjr1sr5rvg99vb20cki03ay29g-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/nwy73lby94rv8jql92xhxp0wx6gxwjb2-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9qrxkya37d0ajls3yygy0ry268p805v7-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1819.76aafbf4bf4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(demo): `""`
 - channels(root): `"nixos-18.09.1819.76aafbf4bf4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53296
