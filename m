From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when trying to switch NixOS (16.09) architecture
Date: Thu, 13 Oct 2016 17:10:09 +0000
Message-ID: <19471.c253576509@nixpkgs.nixlore.dev>
In-Reply-To: <19471@nixpkgs.nixlore.dev>
References: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471#issuecomment-253576509
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbvermaa / ikwildrpepper:

```
echo "builtins.currentSystem" | nix-instantiate --eval-only -
returns: 
"i686-linux"
```

@RonnyPfannschmidt / ronny:

```
setting "boot.kernelPackages = pkgs.linuxPackages_4_4.kernel.x86_64-linux;" in configuration.nix fails with:
attribute `x86_64-linux` missing at /etc/nixos/configuration.nix

This is probably because I am trying to specify the package architecture with a dot ('kernel.x86_64-linux') and there is no such package. I could just specify  "boot.kernelPackages = pkgs.linuxPackages_4_4.kernel"; but that would not change anything since this would still get the 4.4 kernel for i686-linux
```
