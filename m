From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 09:40:38 +0000
Message-ID: <88767.rc430285833@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430285833
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -71,8 +72,12 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    postFixup = ''
> -    mkdir -p $out/bin
> -    cp _build/src/squeekboard $out/bin/
> +    mkdir -p $out/bin $out/share/applications/
> +    substituteInPlace "$out/usr/local/share/applications/sm.puri.Squeekboard.desktop" \
> +        --replace "@squeekboard@" "$out"

We can have upstreams build system directly substitute this. I opened https://source.puri.sm/Librem5/squeekboard/-/merge_requests/352.
