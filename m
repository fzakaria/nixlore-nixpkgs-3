From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paraview: 5.4.0 -> 5.4.1
Date: Fri, 01 Dec 2017 12:45:09 +0000
Message-ID: <32229.rc154337031@nixpkgs.nixlore.dev>
In-Reply-To: <32229.patch.fcd16d3338e1@nixpkgs.nixlore.dev>
References: <32229@nixpkgs.nixlore.dev> <32229.patch.fcd16d3338e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32229#discussion_r154337031
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -29,17 +33,16 @@ stdenv.mkDerivation rec {
> [...]
> -   # theoretically the following should be fine, but there is an error
> -   # due to missing libqminimal when not using qt5.full
> -
> -   # qtbase qtx11extras qttools
> -   full
> -   ];
> +  buildInputs = [ 
> +    cmake

`cmake` belongs to `nativeBuildInputs`
