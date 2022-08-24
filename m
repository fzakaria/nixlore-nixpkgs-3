From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete NIXOS_EXTRA_MODULE_PATH environment variable?
Date: Wed, 24 Aug 2022 04:35:56 +0000
Message-ID: <62116.c1225180043@nixpkgs.nixlore.dev>
In-Reply-To: <62116@nixpkgs.nixlore.dev>
References: <62116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62116#issuecomment-1225180043
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Came here because of [#50301](https://github.com/NixOS/nixpkgs/issues/50301)

Updated the reproducer:
```bash
nix \
build \
--impure \
--expr \
'
(
  import (builtins.getFlake "github:NixOS/nixpkgs/963d27a0767422be9b8686a8493dcade6acee992") 
  { 
    overlays = [ (final: prev: { nginxStable = null; }) ]; 
  }
).nixosTests.nginx
'
```

It works but it should not.
> Overlays have no effect on `nixosTests`
https://github.com/NixOS/nixpkgs/issues/62116#issuecomment-637700503
