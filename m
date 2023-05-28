From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build own build of package
Date: Sun, 28 May 2023 03:09:03 +0000
Message-ID: <86149.c1565829862@nixpkgs.nixlore.dev>
In-Reply-To: <86149@nixpkgs.nixlore.dev>
References: <86149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86149#issuecomment-1565829862
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is still relevant given how long it's been, but I'll take a swing just in case:

I imagine you're stumbling over the difference between override and overrideAttrs. `override` enables you to override the arguments the package is called with, while `overrideAttrs` enables you to change the attributes themselves. 

Something like this might do what you need:
```nix
{ pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz) {} }:
let
  my-youtubeviewer = (
    pkgs.perl530Packages.WWWYoutubeViewer.overrideAttrs(prev: {
      propagatedBuildInputs = prev.propagatedBuildInputs ++ [
        pkgs.perl530Packages.UnicodeLineBreak
      ];
    }));
in my-youtubeviewer
```

 (this seems to build for me, but it looks like I need API keys to test whether it actually behaves like you expect...)
