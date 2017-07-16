From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: armv7l support
Date: Sun, 16 Jul 2017 09:40:45 +0000
Message-ID: <27419.c315597655@nixpkgs.nixlore.dev>
In-Reply-To: <27419@nixpkgs.nixlore.dev>
References: <27419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27419#issuecomment-315597655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an evaluation error for this change:

```
error: while evaluating ‘oraclejdk8psu_distro’ at /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/top-level/all-packages.nix:5666:38, called from /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/top-level/all-packages.nix:5642:19:      
while evaluating anonymous function at /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/top-level/all-packages.nix:5668:60, called from /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/top-level/all-packages.nix:5668:5:                  
while evaluating ‘callPackageWith’ at /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/lib/customisation.nix:113:35, called from /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/top-level/all-packages.nix:5669:8:                              
while evaluating ‘makeOverridable’ at /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/lib/customisation.nix:72:24, called from /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/lib/customisation.nix:117:8:                                          
while evaluating the file ‘/etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix’:                                                                                                               
anonymous function at /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:1:1 called without required argument ‘sha256_armv7l’, at /etc/nixos/nixpkgs/.review/pr-27419-fze06kij/pkgs/development/compilers/oraclejdk/jdk8psu-linux.nix:1:1     
```

you might want to checkout the `oraclejdk8psu_distro` package.
