From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] KDE: update frameworks and applications
Date: Sun, 12 Feb 2017 14:29:06 +0000
Message-ID: <22698.rc100693673@nixpkgs.nixlore.dev>
In-Reply-To: <22698.rc100693216@nixpkgs.nixlore.dev>
References: <22698@nixpkgs.nixlore.dev> <22698.rc100693216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22698#discussion_r100693673
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kpackage/allow-external-paths.patch b/pkgs/development/libraries/kde-frameworks/kpackage/allow-external-paths.patch
> @@ -1,11 +1,11 @@
> [...]
>  @@ -820,7 +820,7 @@ PackagePrivate::PackagePrivate()
>       : QSharedData(),
> -       fallbackPackage(0),
> -       metadata(0),
> +       fallbackPackage(nullptr),
> +       metadata(nullptr),
>  -      externalPaths(false),
>  +      externalPaths(true),

You changed the setting, from `true` to `false` no? Did you encounter problems when the value was `false`?
