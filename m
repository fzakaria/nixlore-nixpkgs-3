From: "kindaro" <kindaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghc` does not support Unicode, reports locale encoding ASCII.
Date: Wed, 10 Jul 2019 21:53:45 +0000
Message-ID: <64603.c510243476@nixpkgs.nixlore.dev>
In-Reply-To: <64603@nixpkgs.nixlore.dev>
References: <64603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64603#issuecomment-510243476
X-GitHub-Login: kindaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this file does exist.

If I set `LANG` as you say, something strange happens. I cannot quite explain, let me rather show.

1.
        % export LANG=C.UTF-8

        % ghc -e 'putStrLn "<ce><bb>"'
        λ
        % stack ghc -- -e 'putStrLn "<ce><bb>"'
        <interactive>:0:11: error:
            lexical error in string/character literal at character '\56526'

2.
        % export LANG=en_US.UTF-8

        % ghc -e 'putStrLn "λ"'
        <interactive>:0:11: error:
            lexical error in string/character literal at character '\56526'
        % stack ghc -- -e 'putStrLn "λ"'
        λ

So, whenever neither Zsh not Stack can do anything with Unicode, `ghc` can. And the other way around. _(I have no idea why Zsh cannot deal with `C.UTF-8`, but that is a whole other question.)_

To clarify:
* Zsh is installed via Arch package system.
* `ghc` is installed via Nix.
* `stack ghc` runs another `ghc` that is installed via Stack installed via Nix.

I can live with one terminal set to `C.UTF-8` and another to `en_US.UTF-8`, but it can hardly be called life.
