From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLinux: add overrides for modules
Date: Mon, 05 Mar 2018 06:38:56 +0000
Message-ID: <34672.c370323790@nixpkgs.nixlore.dev>
In-Reply-To: <34672@nixpkgs.nixlore.dev>
References: <34672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34672#issuecomment-370323790
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to merge the 2 sets as requested  but then  
```
 buildLinux = makeOverridable (import ../os-specific/linux/kernel/generic.nix {
    inherit stdenv buildPackages ncurses callPackage overrideCC gcc7 perl bison flex;
  });
```
triggers
```
$ nix-build -A linux_4_15                                                                                                                                                                                                                   
error: while evaluating 'callPackageWith' at /home/teto/nixpkgs/lib/customisation.nix:113:35, called from /home/teto/nixpkgs/pkgs/top-level/all-packages.nix:13178:16:
while evaluating 'makeOverridable' at /home/teto/nixpkgs/lib/customisation.nix:72:24, called from /home/teto/nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at /home/teto/nixpkgs/pkgs/os-specific/linux/kernel/linux-4.15.nix:1:1, called from /home/teto/nixpkgs/lib/customisation.nix:74:12:
while evaluating 'makeOverridable' at /home/teto/nixpkgs/lib/customisation.nix:72:24, called from /home/teto/nixpkgs/pkgs/os-specific/linux/kernel/linux-4.15.nix:5:1:
anonymous function at /home/teto/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:1:1 called without required argument 'src', at /home/teto/nixpkgs/pkgs/top-level/all-packages.nix:13444:33

```
and I believe we still want to make it overridable, we don't want every buildLinux call to pass all arguments, only src/patches.

NB: I also made `arch` overridable as I've started to use LKL, aka the Linux Kernel Library and would like eventually to have LKL use a generated config,  lkl derivation is here https://github.com/teto/nixpkgs/blob/kernel_overrides/pkgs/applications/virtualization/lkl/default.nix)
