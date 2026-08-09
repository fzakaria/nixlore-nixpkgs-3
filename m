From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:41:08 +0000
Message-ID: <550761.rc3743819660@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.2d25e03cde7d@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.2d25e03cde7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743819660
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809124108.dGUtKRQHjv1QVJ4W9-5eMqdhTwur9wS05v4Jeq9KHeI@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtsensors.nix b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
> @@ -12,4 +13,14 @@ qtModule {
>      qtdeclarative
>      qtsvg
>    ];
> +
> +  buildInputs = [
> +    # sensorfw # not available in nixpkgs

Maybe it wouldn't be too hard to package it? Also, I'd treat that in a separate commit.
