From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.nautilus: apply interactive_search.patch (by Daniel Wyatt)
Date: Thu, 09 Jul 2015 17:29:14 +0000
Message-ID: <8704.c120079929@nixpkgs.nixlore.dev>
In-Reply-To: <8704@nixpkgs.nixlore.dev>
References: <8704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8704#issuecomment-120079929
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman,

I'm not sure how to override a recursive derivation like gnome3.  This does not work:

``` nix
    packageOverrides = pkgs: rec {
      gnome3 = pkgs.gnome3 // {
        nautilus = pkgs.stdenv.lib.overrideDerivation pkgs.gnome3.nautilus (oldAttrs: {
          patches = oldAttrs.patches ++ [ ./patches/Interactive_search.patch ];
        });
      };
```

How can I fix?
