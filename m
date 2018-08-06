From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins: expose mkDerivation for creating a TMUX plugins
Date: Mon, 06 Aug 2018 19:12:07 +0000
Message-ID: <44560.rc207999072@nixpkgs.nixlore.dev>
In-Reply-To: <44560.patch.e8a5f6c22552@nixpkgs.nixlore.dev>
References: <44560@nixpkgs.nixlore.dev> <44560.patch.e8a5f6c22552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44560#discussion_r207999072
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -44,14 +44,12 @@ let
> [...]
> -    buildPhase = ":";
> -    configurePhase =":";
> -  } // a);
>  
>  in rec {
>  
> -  battery = buildTmuxPluginFrom2Nix {
> +  mkDerivation = a: (buildTmuxPlugin a);

This is exactly the same as `mkDerivation = buildTmuxPlugin` because of currying. This means you can just declare `mkDerivation` above directly, then `inherit mkDerivation;` here. Or declaring `mkDerivation` here would work as well (because it's in a `rec`).
