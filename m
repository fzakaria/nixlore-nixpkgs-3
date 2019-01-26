From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebengine: fix on darwin
Date: Sat, 26 Jan 2019 20:35:05 +0000
Message-ID: <53848.rc251211871@nixpkgs.nixlore.dev>
In-Reply-To: <53848.patch.56dcf6e1f6bd@nixpkgs.nixlore.dev>
References: <53848@nixpkgs.nixlore.dev> <53848.patch.56dcf6e1f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848#discussion_r251211871
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -65,33 +66,46 @@ qtModule {
> [...]
>          --replace /usr ${stdenv.cc} \
>          --replace "isEmpty(QMAKE_MAC_SDK_VERSION)" false
> 
> -    # FIXME Needed with old Apple SDKs
> -    # Abandon all hope ye who try to make sense of this.
> +    ''
> +    # TODO remove when new Apple SDK is in
> +    + (if builtins.compareVersions qtCompatVersion "5.11" < 0 then ''

There's functions like `lib.versionOlder`, `lib.versionAtLeast` you can use instead.
