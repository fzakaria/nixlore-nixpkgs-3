From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the_platinum_searcher: 2.1.3 -> 2.1.5
Date: Sun, 30 Apr 2017 20:53:22 +0000
Message-ID: <25360.rc114083930@nixpkgs.nixlore.dev>
In-Reply-To: <25360.rc114083477@nixpkgs.nixlore.dev>
References: <25360@nixpkgs.nixlore.dev> <25360.rc114083477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25360#discussion_r114083930
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/platinum-searcher/default.nix b/pkgs/tools/text/platinum-searcher/default.nix
> @@ -2,20 +2,25 @@
> [...]
>  
>    goDeps = ./deps.nix;
>  
> +  preFixup = stdenv.lib.optionalString stdenv.isDarwin ''
> +    # fixes cycle between $out and $bin
> +    install_name_tool -delete_rpath $out/lib $bin/bin/pt
> +  '';
> +

Yeah I'm not entirely sure. As I understand it it comes from this:

    $ cat /nix/store/fxx9f3qi089r0zhzrryfik5w95dlhbbn-the_platinum_searcher-2.1.5/nix-support/propagated-native-build-inputs
     /nix/store/0xrkg8rz3x7bzf7z0abxncn3hc3ny4wd-the_platinum_searcher-2.1.5-bin
