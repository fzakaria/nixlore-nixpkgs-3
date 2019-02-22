From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Fri, 22 Feb 2019 17:59:05 +0000
Message-ID: <56199.rc259450336@nixpkgs.nixlore.dev>
In-Reply-To: <56199.rc259424577@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.rc259424577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r259450336
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -90,124 +89,126 @@ let self = stdenv.mkDerivation {
> [...]
>  
>    # TODO: Figure out how to enable opencl without having a runtime dependency on clang
> -  configureFlags = [
> +  mesonFlags = [
> +    # https://gitlab.freedesktop.org/search?utf8=✓&snippets=&scope=&search=get_option('datadir')&project_id=176
> +    "--datadir=${placeholder "out"}/share" # "vendorjsondir=\${out}/share/glvnd/egl_vendor.d" https://gitlab.freedesktop.org/mesa/mesa/blob/master/src/egl/meson.build#L156
> +    # NOTE: Useless since -Dgallium-opencl=disabled?
> +    # https://gitlab.freedesktop.org/search?utf8=✓&snippets=&scope=&search=get_option('sysconfdir')&project_id=176

We would need to patch [this line](https://gitlab.freedesktop.org/mesa/mesa/blob/3090c6b9e9c114b3438be83399c7bed12f920505/src/gallium/targets/opencl/meson.build#L71), replacing `get_option('sysconfdir')` with `get_option('prefix'), 'etc'`
