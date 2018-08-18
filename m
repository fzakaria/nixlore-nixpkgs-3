From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: Darwin support, fix dependencies and installed outputs
Date: Sat, 18 Aug 2018 18:17:08 +0000
Message-ID: <45300.rc211082597@nixpkgs.nixlore.dev>
In-Reply-To: <45300.patch.07eebd36293d@nixpkgs.nixlore.dev>
References: <45300@nixpkgs.nixlore.dev> <45300.patch.07eebd36293d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45300#discussion_r211082597
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/quaternion/default.nix b/pkgs/applications/networking/instant-messengers/quaternion/default.nix
> @@ -11,20 +11,30 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
>      substituteInPlace $out/share/applications/quaternion.desktop \
>        --replace 'Exec=quaternion' "Exec=$out/bin/quaternion"
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    mv $out/bin $out/Applications

Is the application the only thing in bin? It's probably better to only move the application in case anything else ever gets added.
