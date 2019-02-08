From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: clean-up
Date: Fri, 08 Feb 2019 17:38:54 +0000
Message-ID: <55452.rc255169001@nixpkgs.nixlore.dev>
In-Reply-To: <55452.patch.a16073e9832b@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev> <55452.patch.a16073e9832b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452#discussion_r255169001
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gradio/default.nix b/pkgs/applications/audio/gradio/default.nix
> @@ -51,15 +49,18 @@ in stdenv.mkDerivation rec {
> [...]
>      desktop-file-utils
> -    gsettings-desktop-schemas
>    ] ++ gst_plugins;
>  
> -  enableParallelBuilding = true;
> +  patchPhase = ''
> +    # Disable the custom build script to run it in post-install phase
> +    sed -i "/meson.add_install_script('meson_post_install.sh')/d" ./meson.build

Why not use the patch that is already there?
