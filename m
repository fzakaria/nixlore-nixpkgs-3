From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Tue, 14 May 2019 21:18:11 +0000
Message-ID: <61366.rc284004663@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283505400@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283505400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r284004663
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +    qttools                 # build
> +    pkgconfig               # build
> +    deepin-gettext-tools    # build
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    avfs                   # recommended

I'd use a patch with `runtimeShell` for `bash`,  `procps` for `ps`, and `gnugrep` and or substitution.

More hardcoded paths at https://github.com/linuxdeepin/dde-file-manager/blob/9dace08c2eb697a8b10447f61f974fd16be271fb/dde-file-manager-lib/controllers/fileeventprocessor.cpp#L51
