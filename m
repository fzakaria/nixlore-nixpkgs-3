From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils and gcc manpages hidden by wrappers
Date: Wed, 01 Aug 2018 22:06:17 +0000
Message-ID: <43547.c409740533@nixpkgs.nixlore.dev>
In-Reply-To: <43547@nixpkgs.nixlore.dev>
References: <43547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-409740533
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari ```nix run``` has no knowledge of MANPATH. It only touches PATH. I think there may be a way to get MANPATH set based on PATH but I have never gotten that to work (multiple outputs probably break it).

For now you can do:
```
MANPATH=$(nix-build -E 'with import <nixpkgs> {}; lib.getOutput "man" stdenv.cc.bintools.bintools')/share/man man ld
MANPATH=$(nix-build -E 'with import <nixpkgs> {}; lib.getOutput "man" stdenv.cc.cc')/share/man man gcc
```
We definitely need a more versatile solution for this though.

A lot of people have setups to collect all of the manpages to install:
```
{
  packageOverrides = pkgs: with pkgs; {
    manpages = buildEnv {
      name = "manpages";
      paths = [ stdenv.cc.cc stdenv.cc.bintools.bintools ];
      extraOutputsToInstall = ["man"];
      pathsToLink = [ "/share/man" ];
    };
  };
}
```
Then you can just do ```nix-env -iA manpages```. Then just do ```export MANPATH=$HOME/.nix-profile/share/man```. But this is kind of a high bar to setup correctly.
