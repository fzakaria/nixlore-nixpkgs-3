From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: init at 1.0.7
Date: Tue, 27 Aug 2019 20:42:10 +0000
Message-ID: <67569.rc318287443@nixpkgs.nixlore.dev>
In-Reply-To: <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev> <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569#discussion_r318287443
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildInputs = [ curl libX11 libGL openal ];
> +
> +  #We need to copy the game in a writable folder, as it use it's installasion folder to save data
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ClassiCube $out/bin/.ClassiCube
> +    echo "#!${bash}/bin/bash
> +mkdir -p ~/.ClassiCube

Indenting is broken here.
