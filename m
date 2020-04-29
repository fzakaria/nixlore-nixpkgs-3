From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Wed, 29 Apr 2020 18:16:12 +0000
Message-ID: <85930.rc417516626@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415110519@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415110519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r417516626
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -59,11 +59,11 @@ stdenv.mkDerivation {
> [...]
>      description = "Microsoft Language Server for Python";
>      homepage = "https://github.com/microsoft/python-language-server";
> -    license = stdenv.lib.licenses.asl20;
> -    maintainers = with stdenv.lib.maintainers; [ thomasjm ];
> -    platforms = with stdenv.lib.platforms; linux;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thomasjm ];
> +    platforms = platforms.linux;

the ``aarch64`` (i.e. ARM) build fails on OfBorg. Can you change this to ``platforms.x86_64-linux`` or ``platforms.x86_64`` (think the first one works, not sure about second, see full list at https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix
So please either fix the aarch64 build (see [OfBorg log](https://logs.nix.ci/?key=nixos/nixpkgs.85930&attempt_id=22fae708-acd9-454f-91a8-fbe9622945ae)) or block aarch64 building.
