From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lumina: use xsession provided
Date: Mon, 25 May 2020 11:08:05 +0000
Message-ID: <88791.rc429876573@nixpkgs.nixlore.dev>
In-Reply-To: <88791.patch.f78e757cf3b6@nixpkgs.nixlore.dev>
References: <88791@nixpkgs.nixlore.dev> <88791.patch.f78e757cf3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88791#discussion_r429876573
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
> @@ -33,19 +33,19 @@ mkDerivation rec {
> [...]
>  
>    buildInputs = [
> -    xorg.libxcb
> -    xorg.libXcursor
> -    xorg.libXdamage
> -    xorg.xcbutilwm
> -    xorg.xcbutilimage
> +    desktop-file-utils

This one should likely go to `nativeBuildInputs`. OR do you need one of 

- desktop-file-edit
- desktop-file-install
- desktop-file-validate
- update-desktop-database

at runtime?
