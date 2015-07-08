From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: more imagemagick mirrors
Date: Wed, 08 Jul 2015 13:55:20 +0000
Message-ID: <8695.c119586998@nixpkgs.nixlore.dev>
In-Reply-To: <8695@nixpkgs.nixlore.dev>
References: <8695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8695#issuecomment-119586998
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this is used by only one package, why have this in mirrors.nix at all? We can just do

```
src = fetchurl {
  urls = [ url1 url2 ... ];
  ...
};
```

in the ImageMagick Nix expression.

(Actually, the `libfpx` package also uses mirror://imagemagick/, but it refers to a `delegates` subdirectory that apparently doesn't exist on these mirrors.)
