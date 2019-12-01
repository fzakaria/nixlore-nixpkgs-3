From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Sun, 01 Dec 2019 02:10:44 +0000
Message-ID: <74242.rc352315015@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc351930866@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc351930866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r352315015
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    for f in "$out/bin/"*; do
> +      wrapProgram "$f" \
> +        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
> +        --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
> +        --suffix XDG_DATA_DIRS : "${cinnamon-desktop}/share" \
> +        --suffix XDG_DATA_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
> +    done
> +  '';

What should I change here then? `postFixUp` => `preFixUp` ?
