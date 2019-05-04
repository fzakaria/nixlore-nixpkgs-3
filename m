From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] deepin: update packages
Date: Sat, 04 May 2019 22:28:11 +0000
Message-ID: <60926.rc280997292@nixpkgs.nixlore.dev>
In-Reply-To: <60926.rc280989030@nixpkgs.nixlore.dev>
References: <60926@nixpkgs.nixlore.dev> <60926.rc280989030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60926#discussion_r280997292
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dtkcore/default.nix b/pkgs/desktops/deepin/dtkcore/default.nix
> @@ -3,41 +3,39 @@
> [...]
>      gsettings-qt
>    ];
>  
>    postPatch = ''
> -    # Only define QT_HOST_DATA if it is empty
> -    sed '/QT_HOST_DATA=/a }' -i src/dtk_module.prf
> -    sed '/QT_HOST_DATA=/i isEmpty(QT_HOST_DATA) {' -i src/dtk_module.prf
> +    searchHardCodedPaths  # debugging

Added an option (`-a`) to enable looking for hints of FHS hard coded files in binary files in helper function `searchHardCodedPaths`. By default it does no look at binary files.
