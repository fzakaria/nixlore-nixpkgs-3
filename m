From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 06:48:38 +0000
Message-ID: <85640.c617585629@nixpkgs.nixlore.dev>
In-Reply-To: <85640@nixpkgs.nixlore.dev>
References: <85640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85640#issuecomment-617585629
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl What I describe is isolation, but also purity. Relying on whatever is in `PATH` to resolve dependencies is relying on global mutable state, which is impure.

The wrapper also doesn't prevent users from deciding what kind of "isolation" they want to have, it makes the decision more explicit:

```nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (texlab.override { tex = tectonic; })
  ];
}
```

If you had multiple TeX distributions installed, then texlab would just select whatever one it finds first, which may not be the one you want. If anything, this should lead to fewer suprises.

The same kind of thing is done for TeX distributions on:
- asciidoc
- ipe
- pidgin-latex
- sphinxcontrib-tikz
- texmacs

Some projects do the patching in the patch / fixup phases, but I created a separate derivation so texlab doesn't need to be rebuilt to change the TeX distribution.
