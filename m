From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: clean-up
Date: Fri, 08 Feb 2019 18:12:11 +0000
Message-ID: <55452.rc255181622@nixpkgs.nixlore.dev>
In-Reply-To: <55452.rc255169001@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev> <55452.rc255169001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452#discussion_r255181622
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

One disadvantage of sed is that is easily missed when it no longer applies. Maybe add `grep … &&`?

Also, use `postPatch`, since overriding `patchPhase` will make it impossible to add new patches.
