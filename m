From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Fri, 22 Feb 2019 16:51:12 +0000
Message-ID: <56199.rc259424577@nixpkgs.nixlore.dev>
In-Reply-To: <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r259424577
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

This will break xmlutil:

https://gitlab.freedesktop.org/mesa/mesa/blob/f3247841040a202faffe4709c07da9bd41693580/src/util/meson.build#L135

We need to use 

```nix
    "--sysconfdir=/etc"
```

And fix the gallium thing in a patch.
