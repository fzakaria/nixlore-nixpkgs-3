From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 11:52:01 +0000
Message-ID: <81833.rc389612516@nixpkgs.nixlore.dev>
In-Reply-To: <81833.rc389593891@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.rc389593891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389612516
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> +#!@shell@
> +if [ -n "$DEBUG" ] ; then
> +  set -x
> +fi
> +
> +PATH="@path@:$PATH"
> +apprun_opt=true

yes, but i thought to remove the -w option and rely on $1 type, then appimage-run <appimage|appimage directory> , but i'd more interested to do that after discussion how to write a useful wrap() function. i make test with rarun2 and will come with proposal. For now thanks to close the PR here, look if you would merge appimage-run in  appimageTools, and finish wrapTypeX removing .
