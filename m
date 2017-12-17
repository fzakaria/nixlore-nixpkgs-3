From: "samunders-core" <samunders-core@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failing due to use of github's unstable archives
Date: Sun, 17 Dec 2017 21:57:55 +0000
Message-ID: <32780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32780
X-GitHub-Login: samunders-core
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As described in https://github.com/NixOS/nix/issues/1735#issuecomment-352082326, fsharp package uses
> fetchurl { url = "https://github.com/X/Y/archive/Z"; }

, which changes its hash over time, thus failing the build unless sources are present in Hydra cache. From my POV very same issue manifests itself with dotnetPackages.RestSharp.src, although it fetches https://www.nuget.org/api/v2/package/RestSharp/105.2.3

### Steps to reproduce
```shell
sam_@lighthouse ~/nixpkgs $ nix-prefetch-url -A dotnetPackages.RestSharp.src
downloading ‘https://www.nuget.org/api/v2/package/RestSharp/105.2.3’... [1040/1125 KiB, 309.9 KiB/s]
path is ‘/home/sam_/nix/store/ybyaxnvz5s5qya4an76apm9jfibkxxxx-RestSharp.105.2.3.zip’
0bilhz8avs17gynp8cq8shy3j5a526b53d6h957xq8221nbjsqid
sam_@lighthouse ~/nixpkgs $
```
vs.
https://github.com/NixOS/nixpkgs/blob/f82b44106c0eabc14263093820d0ee8648195630/pkgs/top-level/dotnet-packages.nix#L208

## Technical details
```shell
sam_@lighthouse ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.6-gentoo, Gentoo, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
find: ‘/nix/var/nix/profiles/per-user’: No such file or directory
sam_@lighthouse ~ $
```
find fails because /home/sam_/nix/store/w0rdv2xvhm88q1wihczpfc1iv7x7sjwl-nix-info/bin/nix-info refers correctly to my homedir installation in all but 1 places (https://github.com/NixOS/nixpkgs/blob/ab8b14cf9204c3084c509d3f07bd21e3b3aae483/pkgs/tools/nix/info/info.sh#L105), after patching:
```shell
sam_@lighthouse ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.6-gentoo, Gentoo, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(profiles): `"nixpkgs-18.03pre122433.8a7b2f889dd, nixos-17.09.2356.cb751f9b1c3"`
 - nixpkgs: `/home/sam_/.nix-defexpr/channels/nixpkgs`

sam_@lighthouse ~ $
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32780
