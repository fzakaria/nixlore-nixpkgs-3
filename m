From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 11:53:57 +0000
Message-ID: <81833.rc389613306@nixpkgs.nixlore.dev>
In-Reply-To: <81833.rc389594069@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.rc389594069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389613306
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> [...]
> +if [ -n "$DEBUG" ] ; then
> +  set -x
> +fi
> +
> +PATH="@path@:$PATH"
> +apprun_opt=true
> +
> +#DEBUG=0

more or less, the work is not yet finish, but i hope the step by step would help people understand the way i try to refactoring this stuff.
