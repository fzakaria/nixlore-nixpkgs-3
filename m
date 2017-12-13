From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package doesn't install properly if it has internal libraries
Date: Wed, 13 Dec 2017 22:12:35 +0000
Message-ID: <32631.c351541984@nixpkgs.nixlore.dev>
In-Reply-To: <32631@nixpkgs.nixlore.dev>
References: <32631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32631#issuecomment-351541984
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some minimal packages that demonstrate it: https://github.com/mat8913/nix-issue-32631

I added this to my config.nix:

    {
      packageOverrides = super0: let self0 = super0.pkgs; in
      {
        haskell = super0.haskell // {
          packages = super0.haskell.packages // {
            ghc821 = super0.haskell.packages.ghc821.override {
              overrides = self: super: {
                package-with-internal-lib = self.callPackage /home/matthew/nix-issue-32631/package-with-internal-lib/default.nix {};
                test-user = self.callPackage /home/matthew/nix-issue-32631/test-user/default.nix {};
              };
            };
          };
        };
      };
    }

Then installed with:

    nix-env -f "<nixpkgs>" -iA haskell.packages.ghc821.test-user
