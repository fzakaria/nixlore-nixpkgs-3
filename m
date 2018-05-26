From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Sat, 26 May 2018 00:30:23 +0000
Message-ID: <41029.c392220440@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-392220440
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file in the Repology source is good inspiration for how other package repositories handle this this kind of problem:

https://github.com/repology/repology-rules/blob/cf597026b26d56411db1245c9728226f09feb56c/500.wildcard.yaml#L52

Repology disambiguates sub package sets by using a `name:` prefix, like `haskell:a50`.

If we added a rule like this, it would handle this for us on Repology:
```
- { setname: "haskell:$0", noflag: not_haskell, name-pat:"(.*)", wwwpart: hackage.haskell.org, family: [nix-unstable, nix-stable] }
```
I'll work on getting that rule in, but it seems like it would be worth changing the name of the package for more general usage.
