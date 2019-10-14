From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 10:11:09 +0000
Message-ID: <71092.c541593468@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#issuecomment-541593468
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout 
>  Why is this additional arion derivation needed?

 - To make it more lightweight by building a static executable as far as haskell libraries are concerned
 - To provide the `arion.build` and `arion.eval` functions (although this is technically an answer to why an addition *expression* is needed)
    - These functions require `builtins.fetchTarball` rather than the usual fetchers because some people do not want to use IFD that doesn't work well on Hydra
 - To rename the product to its actual name. It's called Arion, but that name turned out to be already taken on hackage
 - To include a known-compatible version of docker compose. Arion should package its own version of docker compose. Docker compose itself can not be used with arion projects, so if the user wants to use both programs they should be able to install a different version in the profile (or shell or whatever)
 
>  It also seems somewhat fishy to rely on a "magic" file ./cabal2nix-arion-compose.nix that makes the derivation do something slightly different depending on whether or not it exists.

I do agree in general, but I try to keep the number of variations of the expressions low. This way I can backport the expression without having to maintain another variation of this file. So it does serve a purpose.
Do you think this is an acceptable reason to keep it?
