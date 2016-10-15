From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Sat, 15 Oct 2016 13:11:41 +0000
Message-ID: <19311.c253983467@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-253983467
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possible implementation would be to do:

``` nix
[ 
  {
    goPackagePath = "github.com/Masterminds/vcs";
    fetch = {
      fetcher = "fetchFromGitHub";
      owner = "Masterminds";
      repo = "vcs";
      rev = "fbe9fb6ad5b5f35b3e82a7c21123cfc526cbf895";
      sha256 = "09rdq8k2smwgy6wdslddcq13wg3lzd4amzpy0f8kd0hlxxvas89c";
    };
  }
]
```

And then in your code you could have a condition:

``` nix
if goDep.fetch ? fetcher then fetchdata goDep.fetch else ...
```

and you can retain the other two branches for backward compatibility.

I know the `fetcher` attribute is longer than the `type` one but it allows for more flexibility without having to maintain a map of types to fetchers.
