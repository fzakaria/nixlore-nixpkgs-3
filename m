From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Sun, 11 Mar 2018 15:29:14 +0000
Message-ID: <36785.r102885811@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#pullrequestreview-102885811
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we stuck everything in main derivation then every change will require rofi to be recompiled. It would make more sense to split it. 

in `pkgs/top-level/all-packages.nix` we need :
```nix
{
  
  wrapRofi = callPackage ./../applications/misc/rofi/wrapper.nix {};
  rofi-unwrapped = callPackage ./../applications/misc/rofi {};
  rofi = wrapRofi rofi-unwrapped {};
  
}
```

I would look at neovim as an example how to write a wrapper derivation (`pkgs/applications/editors/neovim/wrapper.nix`)
