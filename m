From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: add run-time dependencies to PATH
Date: Sun, 06 Oct 2019 15:30:36 +0000
Message-ID: <70502.rc331795403@nixpkgs.nixlore.dev>
In-Reply-To: <70502.patch.8a0c8b308572@nixpkgs.nixlore.dev>
References: <70502@nixpkgs.nixlore.dev> <70502.patch.8a0c8b308572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70502#discussion_r331795403
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
> @@ -13,13 +14,21 @@ stdenv.mkDerivation rec {
> [...]
>  
>    inherit patches;
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  # Add run-time dependencies to PATH. Append them to PATH so the user can
> +  # override the dependencies with their own PATH.
> +  postInstall = let

We're actually getting two wrappers here because we're already using `wrapGAppsHook`
See https://hydra.nixos.org/build/102641625/download/1/nixpkgs/manual.html#ssec-gnome-hooks `preFixup` example at the bottom of that section.
