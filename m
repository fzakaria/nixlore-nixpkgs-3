From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] deepin: update packages
Date: Sat, 04 May 2019 17:30:48 +0000
Message-ID: <60926.rc280989259@nixpkgs.nixlore.dev>
In-Reply-To: <60926.rc280989030@nixpkgs.nixlore.dev>
References: <60926@nixpkgs.nixlore.dev> <60926.rc280989030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60926#discussion_r280989259
X-GitHub-Login: worldofpeace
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

`searchHardCodedPaths` should probably be adapted so that it doesn't touch binaries.
