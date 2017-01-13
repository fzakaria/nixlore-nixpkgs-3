From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow platform compatibility to be queried on packages
Date: Fri, 13 Jan 2017 06:38:54 +0000
Message-ID: <21845.c272372515@nixpkgs.nixlore.dev>
In-Reply-To: <21845@nixpkgs.nixlore.dev>
References: <21845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21845#issuecomment-272372515
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about:
```nix
let
  isCompatible = pkg: builtins.elem builtins.currentSystem pkg.meta.platforms;
in
  isCompatible (import <nixpkgs>).acl
```
The problem I see in doing this in a derivation is that just because a dependency builds on a system doesn't mean that we always want it as an input in another derivation (see x11 libs in most GUI application on Darwin). These edge cases make things harder for a sort of automated builtInputs checker.
