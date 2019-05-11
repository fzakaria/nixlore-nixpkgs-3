From: "cinemast" <cinemast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdepim-runtime and akonadi-mime have conflicting files
Date: Sat, 11 May 2019 07:47:46 +0000
Message-ID: <61278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61278
X-GitHub-Login: cinemast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing these packages with `nix-env -i akonadi-mime kdepim-runtime` results in the following error output:

```
installing 'akonadi-mime-18.12.3'
installing 'kdepim-runtime-18.12.3'
building '/nix/store/ncbsa3s7v0i78mw2psng3hmw317xw1wk-user-environment.drv'...
error: packages '/nix/store/aks36n286shir35d0lxlynk63c7hs4ah-akonadi-mime-18.12.3/share/mime/magic' and '/nix/store/52cw4nvagji5smh6d8lfyhmdnz3ryi9f-kdepim-runtime-18.12.3/share/mime/magic' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/ncbsa3s7v0i78mw2psng3hmw317xw1wk-user-environment.drv' failed with exit code 1
error: build of '/nix/store/ncbsa3s7v0i78mw2psng3hmw317xw1wk-user-environment.drv' failed
```


### Steps to reproduce
`nix-env -i akonadi-mime kdepim-runtime`


## Technical details

```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/w7xgdpblmq59blg2qzcdj951rgl2h6v0-bash-interactive-4.4-p23-dev
copying path '/nix/store/w7xgdpblmq59blg2qzcdj951rgl2h6v0-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.0, NixOS, 19.09pre179307.bc94dcf5002 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(cinemast): `"nixpkgs-19.09pre178895.9ebc6ad944c"`
 - channels(root): `"nixos-19.09pre179307.bc94dcf5002, nixpkgs-19.09pre178895.9ebc6ad944c"`
 - nixpkgs: `/home/cinemast/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61278
