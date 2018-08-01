From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix: atom crash on Glib-GIO-ERROR
Date: Wed, 01 Aug 2018 11:52:10 +0000
Message-ID: <44067.rc206849521@nixpkgs.nixlore.dev>
In-Reply-To: <44067.patch.d2595782ca55@nixpkgs.nixlore.dev>
References: <44067@nixpkgs.nixlore.dev> <44067.patch.d2595782ca55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44067#discussion_r206849521
X-GitHub-Login: Mic92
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

@jtojnar I guess wrapGAppsHook is more robust here?
