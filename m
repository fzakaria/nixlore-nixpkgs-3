From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: servant: Don't write to $doc if disabled.
Date: Wed, 15 May 2019 00:53:34 +0000
Message-ID: <61526.rc284053311@nixpkgs.nixlore.dev>
In-Reply-To: <61526.patch.0ef2bbfd0ba2@nixpkgs.nixlore.dev>
References: <61526@nixpkgs.nixlore.dev> <61526.patch.0ef2bbfd0ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61526#discussion_r284053311
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -764,8 +764,16 @@ self: super: {
>          '';
>        };
>      in overrideCabal super.servant (old: {
> +      # If `enableSeparateDocOutput` is false, `$doc` is not set.
> +      # Unfortunately we can't check `enableSeparateDocOutput` directly
> +      # here in nix, so we have to check it in bash.
>        postInstall = old.postInstall or "" + ''
> -        ln -s ${docs} $doc/share/doc/servant

I think you can use ```''${!outputDoc}``` instead
