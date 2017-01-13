From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow platform compatibility to be queried on packages
Date: Fri, 13 Jan 2017 18:27:14 +0000
Message-ID: <21845.c272510573@nixpkgs.nixlore.dev>
In-Reply-To: <21845@nixpkgs.nixlore.dev>
References: <21845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21845#issuecomment-272510573
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess allowBroken would fix that?

so
```nix
let
  isCompatible = pkg: builtins.elem builtins.currentSystem pkg.meta.platforms;
in
  isCompatible (import <nixpkgs> { config.allowBroken = true; }).acl
```
