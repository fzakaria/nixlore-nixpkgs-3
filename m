From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 1.1 -> 3.0
Date: Sun, 09 Jun 2019 10:46:41 +0000
Message-ID: <62821.rc291833572@nixpkgs.nixlore.dev>
In-Reply-To: <62821.rc291813137@nixpkgs.nixlore.dev>
References: <62821@nixpkgs.nixlore.dev> <62821.rc291813137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62821#discussion_r291833572
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jgmenu/default.nix b/pkgs/applications/misc/jgmenu/default.nix
> @@ -22,9 +22,15 @@ stdenv.mkDerivation rec {
> [...]
> +    python3Packages.python
>    ];
>  
> -  makeFlags = [ "prefix=$(out)" ];
> +  makeFlags = [ "prefix=${placeholder "out"}" ];
> +
> +  postPatch = ''
> +    sed -i -e "s,export PATH=\$JGMENU_EXEC_DIR:\$PATH,export PATH=\$JGMENU_EXEC_DIR:$out/bin:\$PATH," src/jgmenu_run

Ok.

Notice that `jgmenu` also needs wrapping, otherwise `result/bin/jgmenu init -i` does not work too, failing to find `jgmenu_run`.
