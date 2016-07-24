From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Multi-package development environments
Date: Sun, 24 Jul 2016 06:54:19 +0000
Message-ID: <10902.c234761456@nixpkgs.nixlore.dev>
In-Reply-To: <10902@nixpkgs.nixlore.dev>
References: <10902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10902#issuecomment-234761456
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, how about:

shell.nix

``` haskell
(haskellPackages.ghcWithPackages (hp: [ hp.pkg1 hp.pkg2 ]).env
```

I’m not sure whether that gives both environments, though. It probably isn’t transitive enough, right?
I’m sorry I misunderstood.
