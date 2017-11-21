From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv setup: Always use both propagated files
Date: Tue, 21 Nov 2017 06:03:14 +0000
Message-ID: <31775.rc152185489@nixpkgs.nixlore.dev>
In-Reply-To: <31775.patch.da19c34d0fd3@nixpkgs.nixlore.dev>
References: <31775@nixpkgs.nixlore.dev> <31775.patch.da19c34d0fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31775#discussion_r152185489
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -33,29 +33,20 @@ addToQMAKEPATH() {
> [...]
> -        if [ -z "$crossConfig" ]; then
>          propagatedUserEnvPkgs+=" $1"
> -        fi
>      fi
>  }
> -envHooks+=(qtEnvHook)
> +if [ "$crossConfig" ]; then
> +   crossEnvHooks+=(qtCrossEnvHook)

`qtEnvHook`
