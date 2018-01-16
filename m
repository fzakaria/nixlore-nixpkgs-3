From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: use threadsafe hdf5
Date: Tue, 16 Jan 2018 02:58:41 +0000
Message-ID: <30682.rc161651768@nixpkgs.nixlore.dev>
In-Reply-To: <30682.patch.2e4c22ba4cbf@nixpkgs.nixlore.dev>
References: <30682@nixpkgs.nixlore.dev> <30682.patch.2e4c22ba4cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682#discussion_r161651768
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec
>  
>    outputs = [ "bin" "dev" "out" "lib" ];
>  
> -  buildInputs = [ unzip cmake openexr hdf5 ];
> +  buildInputs = [ unzip cmake openexr hdf5-threadsafe ];

Please shift unzip and cmake to ```nativeBuildInputs```.
