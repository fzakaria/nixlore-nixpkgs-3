From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: clean-up
Date: Fri, 08 Feb 2019 18:05:33 +0000
Message-ID: <55452.rc255178729@nixpkgs.nixlore.dev>
In-Reply-To: <55452.rc255169001@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev> <55452.rc255169001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452#discussion_r255178729
X-GitHub-Login: Anton-Latukha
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

Mainly - I try to avoid using patches.
Also because it can be seen and controlled at sight what code does.
Also because `sed` can process the lines if the upstream file if it changed, and changing `sed` seems easier, well seems not in this case of single-line, but overall.
