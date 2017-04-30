From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the_platinum_searcher: 2.1.3 -> 2.1.5
Date: Sun, 30 Apr 2017 20:33:02 +0000
Message-ID: <25360.rc114083477@nixpkgs.nixlore.dev>
In-Reply-To: <25360.patch.5c9986e40607@nixpkgs.nixlore.dev>
References: <25360@nixpkgs.nixlore.dev> <25360.patch.5c9986e40607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25360#discussion_r114083477
X-GitHub-Login: bennofs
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

I'm not familar with darwin, but this seems fishy? This seems to remove the dependency from `$bin` to `$out`. But why would `$out` depend on `$bin` ?
