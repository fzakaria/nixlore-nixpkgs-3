From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv setup: Always use both propagated files
Date: Tue, 21 Nov 2017 15:08:22 +0000
Message-ID: <31775.rc152302539@nixpkgs.nixlore.dev>
In-Reply-To: <31775.rc152193401@nixpkgs.nixlore.dev>
References: <31775@nixpkgs.nixlore.dev> <31775.rc152193401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31775#discussion_r152302539
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grantlee/5/setup-hook.sh b/pkgs/development/libraries/grantlee/5/setup-hook.sh
> @@ -4,20 +4,14 @@ providesGrantleeRuntime() {
> [...]
>          propagatedBuildInputs+=" $1"
>          propagatedUserEnvPkgs+=" $1"
>      fi
>  }
> -crossEnvHooks+=(_grantleeCrossEnvHook)
> -
> -_grantleeEnvHook() {
> -    if providesGrantleeRuntime "$1"; then

Ooo I bet it should have been grantlee for both all along.
