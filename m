From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Fri, 26 Jul 2019 23:17:24 +0000
Message-ID: <64669.rc307936803@nixpkgs.nixlore.dev>
In-Reply-To: <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev> <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#discussion_r307936803
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sortmerna/default.nix b/pkgs/applications/science/biology/sortmerna/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake rapidjson pkgconfig ];
> +  buildInputs = [ zlib rocksdb rapidjson ];
> +
> +  preConfigure = ''
> +    cmakeFlagsArray=(
> +      $cmakeFlagsArray
> +      "-DCMAKE_INSTALL_PREFIX=$out")

I did not need this for things to install correctly when testing locally.
Please remove.
