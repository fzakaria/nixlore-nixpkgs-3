From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate more idiomatic code from nix-generate-from-cpan
Date: Sat, 27 Feb 2016 20:52:43 +0000
Message-ID: <10361.c189722846@nixpkgs.nixlore.dev>
In-Reply-To: <10361@nixpkgs.nixlore.dev>
References: <10361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10361#issuecomment-189722846
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't notice this issue before, but I believe the `nix-generate-from-cpan` that is in master now will be more to your liking. Please have a look at the change #10768 for discussion and example output. The `CryptX` package in your description is generated as

``` nix
  "CryptX" = buildPerlModule rec {
    name = "CryptX-0.027";
    src = fetchurl {
      url = "mirror://cpan/authors/id/M/MI/MIK/${name}.tar.gz";
      sha256 = "2af43ccdf1a5db1712671d407173586760b876b90f6eae58555a3f165c9f268c";
    };
    meta = {
      description = "Crypto toolkit";
      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
    };
  };
```
