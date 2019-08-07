From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell developPackage error: creating directory '/nix/var
Date: Wed, 07 Aug 2019 14:39:13 +0000
Message-ID: <45775.c519126891@nixpkgs.nixlore.dev>
In-Reply-To: <45775@nixpkgs.nixlore.dev>
References: <45775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45775#issuecomment-519126891
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
name ? builtins.baseNameOf root
```

Ugh, such code shouldn't exist :)

So what happens is:

1) `developPackage` gets passed `root = ./.`
2) `name` is determined by it's parent directory name (which will be different as it's user specific)
3) `cabal2nix` can't find the cabal file so it falls back to git and other fetchers
