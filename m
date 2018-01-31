From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override version in overlay
Date: Wed, 31 Jan 2018 13:37:11 +0000
Message-ID: <34452.c361934064@nixpkgs.nixlore.dev>
In-Reply-To: <34452@nixpkgs.nixlore.dev>
References: <34452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34452#issuecomment-361934064
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of what will work:

```nix
self: super:
{
  myZlib = super.zlib.overrideAttrs (old: rec {
    name = "zlib-1.2.8";
    src = fetchurl {
      url = "http://www.zlib.net/fossils/${name}.tar.gz";
      sha256 = "039agw5rqvqny92cpkrfn243x2gd4xn13hs3xi6isk55d2vqqr9n";
    };
  });
}
```
