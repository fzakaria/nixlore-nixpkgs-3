From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'mess' build failure
Date: Fri, 03 May 2019 21:51:58 +0000
Message-ID: <60897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60897
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```$ sudo nixos-rebuild switch --upgrade                                                                                                                                                                                                                                                                                        
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/4m40jvi19qwshyb5j7prwniw9hbpw7mi-mess0139s.zip.drv
  /nix/store/7l1lmqifvvbff9znlm795hr0jd8a5723-mame0139s.zip.drv
  /nix/store/6mf5d6v4zn620y5pz4nvzqn7hf1sazpn-mess-0.139.drv
  /nix/store/99bim6bvjlcxdbf3qb7cfcyp0m68p6m7-user-environment.drv
  /nix/store/82b01j263idl6cr80784vwg2fzcsk6ap-etc.drv
  /nix/store/xdxhcjc8xx49vzbnm01nbc23l9afqy3n-nixos-system-nixos-workstation-19.09pre178260.190727db4ea.drv
these paths will be fetched (0.01 MiB download, 0.07 MiB unpacked):
  /nix/store/3k6hy33b1dkdfldii7s5f4vy9lll74x5-mirrors-list
  /nix/store/7i3k0b1pxvva4x91pmv0p4ggirvqqjl3-gconf-3.2.6-dev
copying path '/nix/store/7i3k0b1pxvva4x91pmv0p4ggirvqqjl3-gconf-3.2.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3k6hy33b1dkdfldii7s5f4vy9lll74x5-mirrors-list' from 'https://cache.nixos.org'...
building '/nix/store/7l1lmqifvvbff9znlm795hr0jd8a5723-mame0139s.zip.drv'...
building '/nix/store/4m40jvi19qwshyb5j7prwniw9hbpw7mi-mess0139s.zip.drv'...

trying http://www.progettosnaps.net/MESS/src/mess0139s.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://github.com/mamedev/mame/releases/download/mame0139/mame0139s.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   603    0   603    0     0   1926      0 --:--:-- --:--:-- --:--:--  1926
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download mess0139s.zip from any mirror
builder for '/nix/store/4m40jvi19qwshyb5j7prwniw9hbpw7mi-mess0139s.zip.drv' failed with exit code 1
cannot build derivation '/nix/store/6mf5d6v4zn620y5pz4nvzqn7hf1sazpn-mess-0.139.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/99bim6bvjlcxdbf3qb7cfcyp0m68p6m7-user-environment.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/82b01j263idl6cr80784vwg2fzcsk6ap-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xdxhcjc8xx49vzbnm01nbc23l9afqy3n-nixos-system-nixos-workstation-19.09pre178260.190727db4ea.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xdxhcjc8xx49vzbnm01nbc23l9afqy3n-nixos-system-nixos-workstation-19.09pre178260.190727db4ea.drv' failed
```


### Steps to reproduce
Add mess package and rebuild.


## Technical details
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                  
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.10, NixOS, 19.09pre178260.190727db4ea (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre178260.190727db4ea"`
 - channels(nix): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60897
