From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbook: init at 0.3.1
Date: Wed, 10 Jul 2019 08:23:26 +0000
Message-ID: <64399.rc301940980@nixpkgs.nixlore.dev>
In-Reply-To: <64399.rc301212713@nixpkgs.nixlore.dev>
References: <64399@nixpkgs.nixlore.dev> <64399.rc301212713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64399#discussion_r301940980
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  preBuild = ''
> +    export CGO_CFLAGS="-I${rocksdb}/include"
> +    export CGO_LDFLAGS="-L${rocksdb}/lib -lrocksdb -lstdc++ -lm -lz -lbz2 -lsnappy -llz4"
> +    packr clean && packr
> +  '';
> +
> +  postInstall = ''
> +    rm $bin/bin/{scripts,templates,trezor-common}

Please note, once we have the tool in nixpkgs, I plan on testing it and eventually writing a NixOS module for it.
