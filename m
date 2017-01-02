From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.10.1 -> 0.12.1
Date: Mon, 02 Jan 2017 12:19:12 +0000
Message-ID: <21469.rc94313851@nixpkgs.nixlore.dev>
In-Reply-To: <21469.rc94088284@nixpkgs.nixlore.dev>
References: <21469@nixpkgs.nixlore.dev> <21469.rc94088284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21469#discussion_r94313851
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
> @@ -40,7 +44,178 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    mv bin/* $out/bin
> +    mv bin/* $out/bin # */
> +  '';
> +
> +  passthru.updateScript = writeScript "update-packer" ''

probably it would be good to have this in a separate file. but i understand why it is done inline, it is just easier to iterate. i would say it is up to a maintainer of the package to decide what is easier for them.
