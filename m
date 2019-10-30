From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Wed, 30 Oct 2019 10:27:57 +0000
Message-ID: <71967.rc340535008@nixpkgs.nixlore.dev>
In-Reply-To: <71967.rc338996356@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev> <71967.rc338996356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#discussion_r340535008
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

I don't have any strong opinions on this matter. Whatever solution works for you is fine, IMHO.
