From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Sat, 26 Oct 2019 08:17:59 +0000
Message-ID: <71967.rc339291741@nixpkgs.nixlore.dev>
In-Reply-To: <71967.rc338996356@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev> <71967.rc338996356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#discussion_r339291741
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1272,8 +1272,17 @@ self: super: {
>    # upstream issue: https://github.com/vmchale/atspkg/issues/12
>    language-ats = dontCheck super.language-ats;
>  
> -  # polysemy has occasional test failures from what looks like buggy async tests.
> -  # We think this will probably be fixed when updating to the polysemy version in LTS-15.
> -  polysemy = dontCheck super.polysemy;
> +  # polysemy-plugin requires polysemy >= 1.2.0.0
> +  polysemy = self.polysemy_1_2_2_0;

It is true that we normally don't deviate from the LTS version recommendations. It is not unheard of, though, that we do. :-) For some packages, we just want the latest versions even though it might cause some trouble down the road. The `update-stackage` script even has a [hard-coded list of packages where we just ignore Stackage](https://github.com/NixOS/cabal2nix/blob/master/update-stackage.sh#L26-L43). In case of `polysemy`, I have mixed feelings about deviating from Stackage. On one hand, the package does have very few dependencies. According to http://packdeps.haskellers.com/reverse/polysemy:

![screenshot](https://user-images.githubusercontent.com/28323/67616482-a5045800-f7d9-11e9-8b65-db5d76200c95.jpg)

This means that we can probably deviate from Stackage without breaking anything.

On the other hand, the small number of dependencies also suggests that `polysemy` is probably not that important, really, and deviating from Stackage just to support the latest version might be overkill since it's not clear whether many people are using it.
