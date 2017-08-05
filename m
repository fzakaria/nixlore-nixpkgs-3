From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix some KDE applications
Date: Sat, 05 Aug 2017 15:52:34 +0000
Message-ID: <27931.rc131524519@nixpkgs.nixlore.dev>
In-Reply-To: <27931.patch.771c80d216bb@nixpkgs.nixlore.dev>
References: <27931@nixpkgs.nixlore.dev> <27931.patch.771c80d216bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27931#discussion_r131524519
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/gwenview.nix b/pkgs/applications/kde/gwenview.nix
> @@ -17,5 +17,5 @@ mkDerivation {
>      baloo exiv2 kactivities kdelibs4support kio libkdcraw lcms2 libkipi phonon
>      qtimageformats qtsvg qtx11extras
>    ];
> -  propagatedUserEnvPkgs = [ kipi-plugins ];
> +  propagatedUserEnvPkgs = [ kipi-plugins libkipi kinit.bin ];

Nitpick, but it may be better to use `lib.getBin kinit` because that will always return an output, even when say in the future `kinit` is modified and no longer has a `bin` output.
