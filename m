From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 19:49:27 +0000
Message-ID: <42932.rc199931062@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#discussion_r199931062
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -93,6 +93,8 @@ fi
>  
>  addEnvHooks "$targetOffset" addCMakeParams
>  
> +export CLICOLOR_FORCE=1

I think it makes sense to set this value here, because sometimes packages (e.g. the `cmake` one itself) use `dontUseCmakeConfigure`, but still use `cmake` with custom flags to configure it. These will have colored output too by exporting it here.
