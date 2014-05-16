From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: Update to 5.1.2
Date: Fri, 16 May 2014 05:21:34 +0000
Message-ID: <2653.c43298353@nixpkgs.nixlore.dev>
In-Reply-To: <2653@nixpkgs.nixlore.dev>
References: <2653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2653#issuecomment-43298353
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai 

Alright, the `packageOverrides` approach appears to work. Here's what my `/mnt/etc/nixos/configuration.nix` looks like:

```
{ config, pkgs, ... }:

{
  imports = [ 
    ./hardware-configuration.nix 
  ];

  nixpkgs.config = {
    packageOverrides = pkgs: {
      mkpasswd = pkgs.callPackage (
          { stdenv, fetchurl, perl }:
          stdenv.mkDerivation rec {
          name = "mkpasswd-${version}";

          version = "5.1.2";

          src = fetchurl {
          url = "http://ftp.debian.org/debian/pool/main/w/whois/whois_${version}.tar.xz";
          sha256 = "021f76910e772fa569e299210b36e2eeb20b56dc9ca29edb7e83a21b560a5403";
          };

          buildInputs = [ perl ];

          preConfigure = ''
          substituteInPlace Makefile --replace "prefix = /usr" "prefix = $out"
          '';

          buildPhase = "make mkpasswd";

          installPhase = "make install-mkpasswd";

          meta = {
            homepage = http://ftp.debian.org/debian/pool/main/w/whois/;
            description = ''
              Overfeatured front end to crypt, from the Debian whois package.
              '';
          };
          }) { };
    };
  };
}
```

Ideally I'd split that big chunk of crap out into a separate file, but... you get the idea. Let me know if that works for you.

You might be interested in this, btw:
https://github.com/cstrahan/nix-packer

It's a WIP, but it's coming along :).
