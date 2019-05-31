From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Fri, 31 May 2019 16:38:21 +0000
Message-ID: <50329.c497777758@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-497777758
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working with:
```nix
let
unmodified_nixpkgs = import <nixpkgs> {};
nixpkgs = import <nixpkgs> {
   overlays = [ (self: super: {
      glibc = ....;
   })];
  };
in nixpkgs
```
nixpkgs contains a stdenv with the modified glibc.

ps: the functions `appendOverlays` and `extend` are called after the stages of stdenv have been initialized. So the overriden packages are not in the bootstrap process. Maybe this applies to `config.packageOverrides`...
