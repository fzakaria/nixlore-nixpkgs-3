From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP p11-kit: use meson
Date: Wed, 13 Nov 2019 19:42:21 +0000
Message-ID: <73341.c553567886@nixpkgs.nixlore.dev>
In-Reply-To: <73341@nixpkgs.nixlore.dev>
References: <73341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73341#issuecomment-553567886
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `$out/libexec/p11-kit/trust-extract-compat` is missing from the meson package. Not sure if we still need it.
> 
> Also there might be the problem with `pc` file, if some other packages try to install to `p11_module_configs`:
> 
> ```diff
> --- /nix/store/l22ix8k31ciwj7pq3y4pif9bikw2wvxb-p11-kit-0.23.16.1-dev/lib/pkgconfig/p11-kit-1.pc
> +++ /nix/store/ava1pzrv96lghd6xg2xy2wsynrj3fc4l-p11-kit-0.23.18.1-dev/lib/pkgconfig/p11-kit-1.pc
> @@ -1,23 +1,14 @@
> -prefix=/nix/store/s3i35d5fyssal0h6v6p9ljvcx0q6ky3q-p11-kit-0.23.16.1
> -exec_prefix=${prefix}
> -libdir=/nix/store/s3i35d5fyssal0h6v6p9ljvcx0q6ky3q-p11-kit-0.23.16.1/lib
> -includedir=/nix/store/l22ix8k31ciwj7pq3y4pif9bikw2wvxb-p11-kit-0.23.16.1-dev/include
> -datarootdir=${prefix}/share
> -datadir=${datarootdir}
> -pkgdatadir=${datarootdir}/p11-kit
> -sysconfdir=/etc
> -p11_module_configs=${pkgdatadir}/modules
> -p11_module_path=/nix/store/s3i35d5fyssal0h6v6p9ljvcx0q6ky3q-p11-kit-0.23.16.1/lib/pkcs11
> -p11_trust_paths=
> -proxy_module=/nix/store/s3i35d5fyssal0h6v6p9ljvcx0q6ky3q-p11-kit-0.23.16.1/lib/p11-kit-proxy.so
> +prefix=/nix/store/b5d8cv4v688jp7lgnkjl6n81475va3vn-p11-kit-0.23.18.1
> +libdir=${prefix}/lib
> +includedir=/nix/store/ava1pzrv96lghd6xg2xy2wsynrj3fc4l-p11-kit-0.23.18.1-dev/include
>  
> -# This is for compatibility. Other packages were using this to determine
> -# the directory they should install their module configs to, so override
> -# this and redirect them to the new location
> -p11_system_config_modules=${pkgdatadir}/modules
> +p11_module_configs=/nix/store/b5d8cv4v688jp7lgnkjl6n81475va3vn-p11-kit-0.23.18.1/share/p11-kit/modules
> +p11_module_path=/nix/store/b5d8cv4v688jp7lgnkjl6n81475va3vn-p11-kit-0.23.18.1/lib/pkcs11
> +proxy_module=/nix/store/b5d8cv4v688jp7lgnkjl6n81475va3vn-p11-kit-0.23.18.1/lib/p11-kit-proxy.so
> +p11_system_config_modules=/nix/store/b5d8cv4v688jp7lgnkjl6n81475va3vn-p11-kit-0.23.18.1/share/p11-kit/modules
>  
>  Name: p11-kit
>  Description: Library and proxy module for properly loading and sharing PKCS#11 modules.
> -Version: 0.23.16
> +Version: 0.23.18
>  Libs: -L${libdir} -lp11-kit
>  Cflags: -I${includedir}/p11-kit-1
> ```

Yeah, they seem to be very hardcoded.
* https://github.com/p11-glue/p11-kit/blob/17b2edb1354c5d5080172af45ce55408c5e51d59/p11-kit/meson.build#L292

Maybe we can send them a patch so it's compatible with us.
I could do this if needed.
