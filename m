From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: clean-up
Date: Fri, 08 Feb 2019 17:34:24 +0000
Message-ID: <55452.rc255167401@nixpkgs.nixlore.dev>
In-Reply-To: <55452.rc255143278@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev> <55452.rc255143278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452#discussion_r255167401
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gradio/default.nix b/pkgs/applications/audio/gradio/default.nix
> @@ -51,15 +48,20 @@ in stdenv.mkDerivation rec {
> [...]
> +    # Disable the custom build script to run it in post-install phase
> +    sed -i "/meson.add_install_script('meson_post_install.sh')/d" ./meson.build
> +  '';
>  
> -  enableParallelBuilding = true;
>    postInstall = ''
> +    # Running commands from disabled in patchPhase meson_post_install.sh
> +    gtk-update-icon-cache -qtf "$out"/share/icons/hicolor

Done
