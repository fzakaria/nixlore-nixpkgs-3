From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk-8 is missing liberation_ttf
Date: Wed, 11 Feb 2015 17:25:18 +0000
Message-ID: <6305.c73923482@nixpkgs.nixlore.dev>
In-Reply-To: <6305@nixpkgs.nixlore.dev>
References: <6305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6305#issuecomment-73923482
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember having similar bugs and I tried compiling against fontconfig and similar stuff but I wasn't able to get it to work. What finally did the trick for me was putting gtk in `LD_LIBRARY_PATH`.

Does it work for you if you use and then run what ever you are trying to run in nix-shell? I have to admit that I submitted the openjdk8 package so it's probably my fault, but I am new to nix and not at all an openjdk expert, so I'm not sure I can do much. If you could give me an easy way to reproduce this I could maybe take a look.
```
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
stdenv.mkDerivation {
  name = "lalala";

  buildInputs = [ gtk ];

  shellHook = ''
    export LD_LIBRARY_PATH="${gtk}/lib:$LD_LIBRARY_PATH"
  '';
}
```
