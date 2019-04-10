From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Wed, 10 Apr 2019 11:53:38 +0000
Message-ID: <59231.rc273919417@nixpkgs.nixlore.dev>
In-Reply-To: <59231.rc273707218@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev> <59231.rc273707218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#discussion_r273919417
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -50,7 +50,7 @@ pythonPackages.buildPythonApplication rec {
>  
>    nativeBuildInputs = with pythonPackages; [ sphinx texinfo ];
>  
> -  buildInputs = with pythonPackages; [ unzip numpy mock ];
> +  buildInputs = with pythonPackages; [ unzip mock wheel ];

Here's my result building on aarch64 without an explicit wheel buildInput:

```
building '/nix/store/cn5ly43g6cp0dbz2jfwwb14yjd9fhbm0-tahoe-lafs-1.13.0.drv'...
unpacking sources
unpacking source archive /nix/store/x7ly97zfhsdi9yjf9a12fpaml5jz1rvb-tahoe-lafs-1.13.0.tar.bz2
source root is tahoe-lafs-1.13.0
setting SOURCE_DATE_EPOCH to timestamp 1533495968 of file tahoe-lafs-1.13.0/setup.cfg
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
usage: nix_run_setup [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: nix_run_setup --help [cmd1 cmd2 ...]
   or: nix_run_setup --help-commands
   or: nix_run_setup cmd --help

error: invalid command 'bdist_wheel'
builder for '/nix/store/cn5ly43g6cp0dbz2jfwwb14yjd9fhbm0-tahoe-lafs-1.13.0.drv' failed with exit code 1
cannot build derivation '/nix/store/4fprb64l5q82v4s183bgc6n4r0fxsxhs-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kkl6i9z3y4kzan60j2jbakl6zwswpx0b-nixos-system-nixos-19.09pre174594.0c0954781e2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/189kynzjvgqrlv2q723yn3np939k1g88-nixos-sd-image-19.09pre174594.0c0954781e2-aarch64-linux.img.drv': 1 dependencies couldn't be built
error: build of '/nix/store/189kynzjvgqrlv2q723yn3np939k1g88-nixos-sd-image-19.09pre174594.0c0954781e2-aarch64-linux.img.drv' failed
```
