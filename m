From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Don't ignore old overrides
Date: Thu, 01 Aug 2019 15:04:05 +0000
Message-ID: <62742.c517327069@nixpkgs.nixlore.dev>
In-Reply-To: <62742@nixpkgs.nixlore.dev>
References: <62742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62742#issuecomment-517327069
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified with this that `packageOverrides` still works:
```nix
(import ./. {
  overlays = [(self: super: {
    haskell = super.haskell // {
      packageOverrides = hself: hsuper: {
        flobberglab = "Hello";
      };
    };
  })];
}).haskellPackages.flobberglab
```

I'll go ahead and merge this
