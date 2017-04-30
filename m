From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the_platinum_searcher: 2.1.3 -> 2.1.5
Date: Sun, 30 Apr 2017 21:03:57 +0000
Message-ID: <25360.rc114084163@nixpkgs.nixlore.dev>
In-Reply-To: <25360.rc114083477@nixpkgs.nixlore.dev>
References: <25360@nixpkgs.nixlore.dev> <25360.rc114083477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25360#discussion_r114084163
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

Alright, I don't understand this fully either. But if it works, I guess it is fine for now.
