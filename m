From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Qt: Do not require mkDerivation
Date: Sat, 02 Jan 2021 03:31:58 +0000
Message-ID: <71089.rc550837678@nixpkgs.nixlore.dev>
In-Reply-To: <71089.rc550835342@nixpkgs.nixlore.dev>
References: <71089@nixpkgs.nixlore.dev> <71089.rc550835342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71089#discussion_r550837678
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -1,10 +1,35 @@
> [...]
> +if [ -z "@debug@" ]; then
> +    NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE}${NIX_CFLAGS_COMPILE:+ }-DQT_NO_DEBUG"
> +fi
> +
> +# Integration with CMake:
> +# Set the CMake build type corresponding to how qtbase was built.
> +if [ -n "@debug@" ]; then
> +    cmakeFlags="${cmakeFlags-}${cmakeFlags:+ }-DCMAKE_BUILD_TYPE=Debug"

:+1: It is... possible that did not exist when this pull request was originally drafted. :laughing:
