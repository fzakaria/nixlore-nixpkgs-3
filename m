From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] KDE: update frameworks and applications
Date: Tue, 14 Feb 2017 18:53:31 +0000
Message-ID: <22698.rc101112401@nixpkgs.nixlore.dev>
In-Reply-To: <22698.rc100693216@nixpkgs.nixlore.dev>
References: <22698@nixpkgs.nixlore.dev> <22698.rc100693216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22698#discussion_r101112401
X-GitHub-Login: ttuegel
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

@vandenoever I added this patch. It is required for Plasma to work at all. KDE upstream considers this to be a "security feature" but that's nonsense: if your "security" requires ignoring symlinks, you don't have "security".
