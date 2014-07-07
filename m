From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add ghcForStatic
Date: Mon, 07 Jul 2014 11:46:01 +0000
Message-ID: <3194.c48168537@nixpkgs.nixlore.dev>
In-Reply-To: <3194@nixpkgs.nixlore.dev>
References: <3194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3194#issuecomment-48168537
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay ... the following code snippet in `all-packages.nix` does the trick:

```
haskell = let pkgs_       = pkgs // { gmp = gmp.override { withStatic = true; }; };
              callPackage = newScope pkgs_;
          in callPackage ./haskell-defaults.nix { pkgs = pkgs_; inherit callPackage; };
```

I'm not sure whether it's a good idea for `haskell-defaults.nix` to take both `pkgs` and `callPackage` as arguments, because the latter is a part of the former, actually, but figuring out the proper way to refactor this requires more brain power than I have right now.
