From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 24 May 2020 17:18:20 +0000
Message-ID: <82342.rc429657083@nixpkgs.nixlore.dev>
In-Reply-To: <82342.rc429655428@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.rc429655428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r429657083
X-GitHub-Login: Ma27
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

If the `buildPhase` isn't changed, the `buildPhase` from `buildRustPackage` would've been used, right?
