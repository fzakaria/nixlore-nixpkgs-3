From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: clean-up
Date: Fri, 08 Feb 2019 16:50:25 +0000
Message-ID: <55452.rc255151609@nixpkgs.nixlore.dev>
In-Reply-To: <55452.patch.a16073e9832b@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev> <55452.patch.a16073e9832b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452#discussion_r255151609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gradio/default.nix b/pkgs/applications/audio/gradio/default.nix
> @@ -51,15 +48,20 @@ in stdenv.mkDerivation rec {
> [...]
> +  '';
>  
> -  enableParallelBuilding = true;
>    postInstall = ''
> +    # Running commands from disabled in patchPhase meson_post_install.sh
> +    gtk-update-icon-cache -qtf "$out"/share/icons/hicolor
> +    update-desktop-database -q "$out"/share/applications
>      glib-compile-schemas "$out"/share/glib-2.0/schemas

~~This will be done automatically by glib setup hook.~~
