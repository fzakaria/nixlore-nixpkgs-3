From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 15 Mar 2018 02:11:50 +0000
Message-ID: <37012.rc174660554@nixpkgs.nixlore.dev>
In-Reply-To: <37012.patch.d9aaae55796e@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.patch.d9aaae55796e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r174660554
X-GitHub-Login: Ericson2314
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

We'll need to case on `$hostOffset` to use the correct one of `NIX_{BUILD_,_,TARGET_}LDFLAGS`. See cc-wrapper for details.
