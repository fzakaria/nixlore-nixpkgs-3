From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix: atom crash on Glib-GIO-ERROR
Date: Wed, 01 Aug 2018 12:35:22 +0000
Message-ID: <44067.rc206860712@nixpkgs.nixlore.dev>
In-Reply-To: <44067.rc206849521@nixpkgs.nixlore.dev>
References: <44067@nixpkgs.nixlore.dev> <44067.rc206849521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44067#discussion_r206860712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
> @@ -24,7 +24,9 @@ let
>        sed -i "s/${pname})/.${pname}-wrapped)/" $out/bin/${pname}
>        # sed -i "s/'${pname}'/'.${pname}-wrapped'/" $out/bin/${pname}
>        wrapProgram $out/bin/${pname} \
> -        --prefix "PATH" : "${gvfs}/bin"
> +        --prefix "PATH" : "${gvfs}/bin" \
> +        --suffix "XDG_DATA_DIRS" : "${gtk3}/share/gsettings-schemas/${gtk3.name}/";

Yep, now that electron uses gtk3, `wrapGAppsHook` would work. Although, the PATH would need to be added to `gappsWrapperArgs`.
