From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: add xsetroot and alsaUtils as runtime deps
Date: Mon, 11 Jun 2018 01:00:21 +0000
Message-ID: <41815.rc194276392@nixpkgs.nixlore.dev>
In-Reply-To: <41815.patch.4d486949019b@nixpkgs.nixlore.dev>
References: <41815@nixpkgs.nixlore.dev> <41815.patch.4d486949019b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41815#discussion_r194276392
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
> @@ -15,11 +20,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    makeWrapper
>      pkgconfig
>    ];
>  
>    cargoSha256 = "0169k91pb7ipvi0m71cmkppp1klgp5ghampa7x0fxkyrvrf0dvqg";
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/${name} \

Is `${name}` really the right thing to do here?

Is the binary called `dwm-status-0.4.0` or is it called `dwm-status`?
