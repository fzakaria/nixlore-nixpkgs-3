From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 1.1 -> 3.0
Date: Sat, 08 Jun 2019 17:07:59 +0000
Message-ID: <62821.rc291813137@nixpkgs.nixlore.dev>
In-Reply-To: <62821.patch.94633e2449f9@nixpkgs.nixlore.dev>
References: <62821@nixpkgs.nixlore.dev> <62821.patch.94633e2449f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62821#discussion_r291813137
X-GitHub-Login: Ma27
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

It's way easier to work with `wrapProgram` (you need to add `makeWrapper` to `nativeBuildInputs` for that) here:

```
wrapProgram $out/bin/jgmenu_run \
  --prefix PATH : $extra_path_entry
```
