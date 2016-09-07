From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv should have defaults for gemfile, lockfile and gemset
Date: Wed, 07 Sep 2016 09:40:16 +0000
Message-ID: <18384.c245228807@nixpkgs.nixlore.dev>
In-Reply-To: <18384@nixpkgs.nixlore.dev>
References: <18384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18384#issuecomment-245228807
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @manveru

We could extend the bundlerEnv interface to also accept a `src` argument. In that case the typical usage would be:

``` nix
bundlerEnv {
  name = "...";
  src = ./.;
}
```

It's something we would need anyways if we want to support the `path` directive in the Gemfile (provided it points within the src).
