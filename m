From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Sun, 27 Oct 2019 23:34:20 +0000
Message-ID: <71967.rc339371284@nixpkgs.nixlore.dev>
In-Reply-To: <71967.rc338996356@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev> <71967.rc338996356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#discussion_r339371284
X-GitHub-Login: sevanspowell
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

Ok, so some additional context:

Of the packages that depend on polysemy, `gamgee` is the only package that would be truly affected by a bump to 1.1:
  - axel: currently broken, fixed with bump to 1.1
  - co-log-polysemy: currently broken, will remain broken.
  - gamgee: marked as broken, though builds successfully currently. Will be broken by bump to 1.1.
  - knit-haskell: currently broken, fixed with these changes.
  - polysemy-RandomFu: currently broken, fixed with these changes.
  - polysemy-zoo: currently broken, fixed with these changes.

So that would lean me towards pushing polysemy up to 1.1. I could probably submit a PR to make gamgee work with 1.1.

At the same time, I agree with the statement that "polysemy isn't very important/not many people are using it". Despite being 1.*, it's still a fairly new package. I'm using it primarily out of interest/research.
