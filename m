From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: more reproducible builds
Date: Fri, 02 Dec 2016 14:59:39 +0000
Message-ID: <20856.rc90655712@nixpkgs.nixlore.dev>
In-Reply-To: <20856.rc90639091@nixpkgs.nixlore.dev>
References: <20856@nixpkgs.nixlore.dev> <20856.rc90639091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20856#discussion_r90655712
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.5/qtbase/setup-hook.sh b/pkgs/development/libraries/qt-5/5.5/qtbase/setup-hook.sh
> @@ -91,7 +91,7 @@ _qtSetQmakePath() {
>  
>  if [ -z "$NIX_QT5_TMP" ]; then
>      if [ -z "$NIX_QT_SUBMODULE" ]; then
> -        NIX_QT5_TMP=$(mktemp -d)
> +        NIX_QT5_TMP=$(pwd)/__nix_qt5__

Will check/fix about nix-shell.

It will make, because /tmp path was derandomized year ago. I have dedicated /var/buildroot filesystem, and paths inside sandbox still looks like ``/tmp/${pkg}-drv-0/``

btw can we make single setup-hook.sh for all qt5.x? (and may be reduce amount of qtx.x building by default)
