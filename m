From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Itk: 5.0.1 -> 5.1.0
Date: Tue, 05 May 2020 00:10:46 +0000
Message-ID: <86142.rc419799469@nixpkgs.nixlore.dev>
In-Reply-To: <86142.rc419789485@nixpkgs.nixlore.dev>
References: <86142@nixpkgs.nixlore.dev> <86142.rc419789485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86142#discussion_r419799469
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/default.nix b/pkgs/development/libraries/itk/default.nix
> @@ -23,12 +24,17 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ cmake xz ];
> -  buildInputs = [ libX11 libuuid vtk ] ++ stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
> +  nativeBuildInputs = [ cmake xz makeWrapper ];
> +  buildInputs = [ libX11 libuuid vtk ] ++ stdenv.lib.optionals stdenv.isDarwin [ Cocoa ];
> +  propagatedBuildInputs = [ pkgconfig ];
> +
> +  postInstall = with stdenv.lib; ''

Done, thanks.
