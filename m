From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override a Haskell package set of a specific compiler version
Date: Thu, 14 Jun 2018 15:36:00 +0000
Message-ID: <42022.c397339559@nixpkgs.nixlore.dev>
In-Reply-To: <42022@nixpkgs.nixlore.dev>
References: <42022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42022#issuecomment-397339559
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  pkgs = import <nixpkgs> {
    config.packageOverrides = pkgs: {

      haskell = pkgs.haskell // {
        packages = pkgs.haskell.packages // {
          ghc822 = pkgs.haskell.packages.ghc822.extend (self: super: {
            # my overridden Haskell packages here
          });
        };
      };

    };
  };
}
```
Thanks to @Infinisil
