From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 22 Mar 2018 21:33:54 +0000
Message-ID: <37012.rc176579068@nixpkgs.nixlore.dev>
In-Reply-To: <37012.rc174660554@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.rc174660554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r176579068
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/gettext-setup-hook.sh b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
> @@ -5,3 +5,13 @@ gettextDataDirsHook() {
>  }
>  
>  addEnvHooks "$hostOffset" gettextDataDirsHook
> +
> +# libintl must be listed in load flags on non-Glibc
> +# it doesn't hurt to have it in Glibc either though
> +gettextLdflags() {
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -lintl"

Does this still need to be changed? @Ericson2314
