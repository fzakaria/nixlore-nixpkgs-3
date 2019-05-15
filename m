From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: servant: Don't write to $doc if disabled.
Date: Wed, 15 May 2019 20:02:21 +0000
Message-ID: <61526.rc284427323@nixpkgs.nixlore.dev>
In-Reply-To: <61526.rc284053311@nixpkgs.nixlore.dev>
References: <61526@nixpkgs.nixlore.dev> <61526.rc284053311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61526#discussion_r284427323
X-GitHub-Login: nh2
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

@matthewbauer explained me on Github: `${!var}` is bash "variable dereferencing", where `outputDoc` is a variable that's either `out` or `doc`.

So this makes sense.

I've changed it accordingly.
