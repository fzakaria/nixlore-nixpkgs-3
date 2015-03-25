From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.ghcWithPackages is removed by `nix-env -u`
Date: Wed, 25 Mar 2015 17:15:36 +0000
Message-ID: <6575.c86127380@nixpkgs.nixlore.dev>
In-Reply-To: <6575@nixpkgs.nixlore.dev>
References: <6575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6575#issuecomment-86127380
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've worked around this for the moment with

```
(haskellngPackages.ghcWithPackages cabalPackages).overrideDerivation (drv: { 
  name = "haskell-env";
})
```
