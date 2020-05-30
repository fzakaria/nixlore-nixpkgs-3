From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sat, 30 May 2020 19:29:16 +0000
Message-ID: <82342.rc432880747@nixpkgs.nixlore.dev>
In-Reply-To: <82342.rc429655428@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.rc429655428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r432880747
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
> @@ -33,6 +33,10 @@ rustPlatform.buildRustPackage rec {
>      EOF
>    '';
>  
> +  buildPhase = ''
> +    make build
> +  '';

Right.
