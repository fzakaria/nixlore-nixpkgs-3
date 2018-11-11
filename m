From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sun, 11 Nov 2018 01:43:04 +0000
Message-ID: <49685.rc232471815@nixpkgs.nixlore.dev>
In-Reply-To: <49685.rc232463094@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev> <49685.rc232463094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#discussion_r232471815
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -70,27 +70,46 @@ let rpath = lib.makeLibraryPath [
> [...]
> +        ln -sf $BINARY $out/bin/brave-browser
>  
>          patchelf \
>              --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -            --set-rpath "${rpath}" $out/bin/brave
> +            --set-rpath "${rpath}" $BINARY
> +
> +        # Fix paths

Right, I already did `cp` the content of `usr/` to `$out` at L89.
