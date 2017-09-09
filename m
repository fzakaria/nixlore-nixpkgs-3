From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble rendering fonts in IntelliJ when using OpenJDK from nixpkgs
Date: Sat, 09 Sep 2017 14:19:45 +0000
Message-ID: <29151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29151
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially [posted this on StackOverflow](https://stackoverflow.com/questions/46124198/how-to-correctly-configure-fonts-for-openjdk-apps-in-nixpkgs) in case it was something I was doing wrong, but as I wrote and tested I became convinced that the issue wasn't with Docker or using X in some way special, but with nixpkgs, most likely the openjdk.

## Issue description

I have not tested in NixOS, but only using nixpkgs in Ubuntu 16.04. Characters in IntelliJ appear to randomly render - [sometimes they do, sometimes they don't](https://i.stack.imgur.com/FtJkY.png).

### Steps to reproduce

 **Using Docker**

1. Clone [this repo](https://github.com/CornellCAC/docker-nix-intellij)
2. `source build.sh`
3. `./idea.sh`  This will start the container
4. `idea-ultimate` This should be run inside the container

Compare to https://github.com/kurron/docker-intellij which has a similar setup that this is based on, including an Ubuntu 16.04 base image but no nixpkgs, and works.

Note that idea.sh runs `xhost +` and performs some volume mounts, so please inspect before running if you are concerned.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
[nix-shell:~]$ cat /etc/lsb-release 
DISTRIB_ID=Ubuntu
DISTRIB_RELEASE=16.04
DISTRIB_CODENAME=xenial
DISTRIB_DESCRIPTION="Ubuntu 16.04.3 LTS"
```
* Nix version: (run `nix-env --version`)
```
[nix-shell:~]$ nix-env --version
nix-env (Nix) 1.11.14
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
[nix-shell:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"18.03pre114739.d0d905668c"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
[nix-shell:~]$ grep build-use-sandbox /etc/nix/nix.conf
grep: /etc/nix/nix.conf: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29151
