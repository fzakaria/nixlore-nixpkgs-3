From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] deepin: update packages
Date: Sat, 04 May 2019 20:42:23 +0000
Message-ID: <60926.rc280994656@nixpkgs.nixlore.dev>
In-Reply-To: <60926.rc280989030@nixpkgs.nixlore.dev>
References: <60926@nixpkgs.nixlore.dev> <60926.rc280989030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60926#discussion_r280994656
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

> this should stay around? last time I saw it, it garbled build output…

Deepin makes heavy use of hard coded FHS paths in its code (like `/usr/lib/dde-daemon/`). This shell function help to locate them. The build output is not exactly garbled. It is just extended with information of possible occurrences of them. The use of colors in the output of grep may make it seem garbled when seen in an environment that does not show ASCII colors. But it has been very valuable for development, and re-adding it every time is not viable. Therefore I prefer to keep them.
