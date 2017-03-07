From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Git: Make the patchset more granular.
Date: Tue, 07 Mar 2017 11:00:32 +0000
Message-ID: <23589.rc104640654@nixpkgs.nixlore.dev>
In-Reply-To: <23589.patch.b7427945202d@nixpkgs.nixlore.dev>
References: <23589@nixpkgs.nixlore.dev> <23589.patch.b7427945202d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23589#discussion_r104640654
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -26,12 +26,12 @@ stdenv.mkDerivation {
> [...]
> -    ./docbook2texi.patch
>      ./symlinks-in-bin.patch
>      ./git-sh-i18n.patch
>      ./ssh-path.patch
>      ./ssl-cert-file.patch
> -  ];
> +  ] ++ stdenv.lib.optionals withManual [ ./docbook2texi.patch ]
> +    ++ stdenv.lib.optionals guiSupport [ ./ssh-path.patch ];

I think you've renamed that file as part of this change.
