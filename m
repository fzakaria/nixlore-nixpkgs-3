From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: package update
Date: Wed, 04 May 2016 08:12:54 +0000
Message-ID: <15207.c216777701@nixpkgs.nixlore.dev>
In-Reply-To: <15207@nixpkgs.nixlore.dev>
References: <15207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15207#issuecomment-216777701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not a nice way to use `makeLibraryPath`. I'd suggest something like below, though it would still be better if someone checked running with the result before we merge it.

``` nix
let # to fix highlighting
LD_LIBRARY_PATH = with xorg; stdenv.lib.makeLibraryPath
  [ libXrandr libXrender libXext libX11 libXinerama libSM libICE stdenv.cc.cc ];
```
