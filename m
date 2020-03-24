From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rofi-calc: init at 1.6
Date: Tue, 24 Mar 2020 20:57:01 +0000
Message-ID: <83136.rc397455770@nixpkgs.nixlore.dev>
In-Reply-To: <83136.patch.573392f743f2@nixpkgs.nixlore.dev>
References: <83136@nixpkgs.nixlore.dev> <83136.patch.573392f743f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83136#discussion_r397455770
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
> @@ -1,23 +1,25 @@
> [...]
>      ln -s ${rofi-unwrapped}/bin/* $out/bin
>  
>      rm $out/bin/rofi
>      makeWrapper ${rofi-unwrapped}/bin/rofi $out/bin/rofi \
>        --prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share \
> -      ${if theme != null then ''--add-flags "-theme ${theme}"'' else ""}
> +      ${lib.optionalString (theme != null) ''--add-flags "-theme ${theme}"''} \
> +      ${lib.optionalString (builtins.length plugins != 0) ''--add-flags "-plugin-path $out/lib/rofi"''}

```suggestion
      ${lib.optionalString (plugins != []) ''--add-flags "-plugin-path $out/lib/rofi"''}
```
