From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Build Failure]: Unable to build in texlive from scratch to a custom NIX_STORE
Date: Sun, 23 Sep 2018 23:44:36 +0000
Message-ID: <47157.c423856844@nixpkgs.nixlore.dev>
In-Reply-To: <47157@nixpkgs.nixlore.dev>
References: <47157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47157#issuecomment-423856844
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji, thanks for the response.

I am building packages using nix on an old version of linux kernel
Linux $(hostname) 2.6.32-696.13.2.el6.x86_64 #1 SMP Fri Sep 22 12:32:14 EDT 2017 x86_64 GNU/Linux

Therefore, I have a forked version of the nixpkgs repo from tag 17.09.

I am building using following script:
```bash
#!/usr/bin/env bash
#FILENAME: install-pkgs.sh

pkg_name=$1
export NIX_PATH="$NIX_PATH:nixpkgs-dev-1709=$PWD"
nix-env -f "<nixpkgs-dev-1709>" -iA $pkg_name -j 16
```
In order to run the following command, I need to install nix-info. But the compiler fails to build glibc-2.26 stating that kernel is too old. **I am not sure then how other packages have been build without glibc till now.**
```bash
nix-shell -p nix-info --run "nix-info -m"
```
I have ~/.config/nixpkgs/config.nix file to declare packages. But I do not have nix.conf. All the variables need to setup the nix environment are setup by a script nix.sh created by nix itself.
```bash
source ~/.nix-profile/etc/profile.d/nix.sh
```
