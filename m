From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build ghci-ng
Date: Tue, 10 Nov 2015 02:49:56 +0000
Message-ID: <10897.c155266554@nixpkgs.nixlore.dev>
In-Reply-To: <10897@nixpkgs.nixlore.dev>
References: <10897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10897#issuecomment-155266554
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it build as:

``` nix
    haskellPackageOverrides = self: super: with pkgs.haskell-ng.lib; {
      ghci-ng = overrideCabal super.ghci-ng (attrs: {
        src = pkgs.fetchFromGitHub {
          owner = "chrisdone";
          repo = "ghci-ng";
          rev = "738f66f3d1f1a3b7ba574fb9c83da793179a42c3";
          sha256 = "0flawgqdn01axkzac3zkzzqgbjm7z7b4y0xwcvr360x1fbnmmp52";
        };
        executableHaskellDepends =
          let deps = with super; [ containers syb time transformers ];
          in attrs.executableHaskellDepends ++ deps;
        version = "0.0.0";
        homepage = "https://github.com/chrisdone/ghci-ng#readme";
    description = "Next generation GHCi";
      });
    };
```
