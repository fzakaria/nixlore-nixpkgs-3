From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-session: init at 4.4.0
Date: Mon, 23 Mar 2020 19:54:16 +0000
Message-ID: <78445.rc396718735@nixpkgs.nixlore.dev>
In-Reply-To: <78445.rc396706071@nixpkgs.nixlore.dev>
References: <78445@nixpkgs.nixlore.dev> <78445.rc396706071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78445#discussion_r396718735
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
> +      --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH"
> +      --suffix XDG_DATA_DIRS : "${cinnamon-desktop}/share"
> +      --suffix XDG_DATA_DIRS : "${cinnamon-settings-daemon}/etc/xdg"

I had other applications with etc/xdg and just the application having it was enough for that to work, so I'm not sure if this is needed then
