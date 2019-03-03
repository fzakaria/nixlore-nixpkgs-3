From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: support macOS
Date: Sun, 03 Mar 2019 02:30:55 +0000
Message-ID: <56740.rc261849327@nixpkgs.nixlore.dev>
In-Reply-To: <56740.rc261848056@nixpkgs.nixlore.dev>
References: <56740@nixpkgs.nixlore.dev> <56740.rc261848056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56740#discussion_r261849327
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -54,8 +100,13 @@ buildPythonApplication rec {
> [...]
> +    terminfo_src=${if stdenv.isDarwin then
> +      ''"$out/Applications/kitty.app/Contents/Resources/terminfo"''
> +      else
> +      "$out/share/terminfo"}
> +
>      mkdir -p $terminfo/share
> -    mv $out/share/terminfo $terminfo/share/terminfo
> +    mv "$terminfo_src" $terminfo/share/terminfo

> Does the app pick up the terminfo dirs?

Are you asking if terminfo files are correctly installed? I'm not sure if the terminfo stuff is properly installed, but the files do exist:

```
$ cat /nix/store/nqyzdmi844za1vqqjh7n2s719ma15y9f-kitty-0.13.3/nix-support/propagated-user-env-packages
/nix/store/frhw04kcjzf0wfz3kby0ahkja10wh8rw-kitty-0.13.3-terminfo
$ find /nix/store/frhw04kcjzf0wfz3kby0ahkja10wh8rw-kitty-0.13.3-terminfo
/nix/store/frhw04kcjzf0wfz3kby0ahkja10wh8rw-kitty-0.13.3-terminfo
/nix/store/frhw04kcjzf0wfz3kby0ahkja10wh8rw-kitty-0.13.3-terminfo/share
/nix/store/frhw04kcjzf0wfz3kby0ahkja10wh8rw-kitty-0.13.3-terminfo/share/terminfo
/nix/store/frhw04kcjzf0wfz3kby0ahkja10wh8rw-kitty-0.13.3-terminfo/share/terminfo/78
/nix/store/frhw04kcjzf0wfz3kby0ahkja10wh8rw-kitty-0.13.3-terminfo/share/terminfo/78/xterm-kitty
```

Do you know how to verify that these terminfo files are working?

Note: kitty's build system is a bit weird. On macOS, it renames the UNIX `share` directory to `kitty.app/Contents/Resources`: https://github.com/strager/kitty/blob/v0.13.3/setup.py#L703
