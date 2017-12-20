From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Wed, 20 Dec 2017 00:06:47 +0000
Message-ID: <32837.c352924715@nixpkgs.nixlore.dev>
In-Reply-To: <32837@nixpkgs.nixlore.dev>
References: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837#issuecomment-352924715
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even pinning it to a exact commit results in the same error:
```shell
$ echo "Data.Text.unpack $ Turtle.format \"foo\"" | nix-shell --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/1d7f90cba209511ff156914e9c3ee4d638aeeabd.tar.gz -p 'ghc.withPackages (p: with p; [ text turtle ])' --command "ghci -XOverloadedStrings"
GHCi, version 8.0.2: http://www.haskell.org/ghc/  :? for help
Prelude> 
<interactive>:1:34: error:
    * Couldn't match type `text-1.2.2.2@text-1.2.2.2-1cn50juu89QSL9QkUVcRY:Data.Text.Internal.Text'
                     with `Data.Text.Internal.Text'
      NB: `Data.Text.Internal.Text'
            is defined in `Data.Text.Internal'
                in package `text-1.2.2.2@text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh'
          `text-1.2.2.2@text-1.2.2.2-1cn50juu89QSL9QkUVcRY:Data.Text.Internal.Text'
            is defined in `Data.Text.Internal'
                in package `text-1.2.2.2@text-1.2.2.2-1cn50juu89QSL9QkUVcRY'
        arising from the literal `"foo"'
    * In the first argument of `Turtle.Format.format', namely `"foo"'
      In the second argument of `($)', namely
        `Turtle.Format.format "foo"'
      In the expression:
        text-1.2.2.2@text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh:Data.Text.Show.unpack
        $ Turtle.Format.format "foo"
Prelude> Leaving GHCi.
```
