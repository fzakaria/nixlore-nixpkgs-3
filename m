From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbook: init at 0.3.1
Date: Mon, 08 Jul 2019 17:26:31 +0000
Message-ID: <64399.rc301212713@nixpkgs.nixlore.dev>
In-Reply-To: <64399.patch.9c0915e88ef0@nixpkgs.nixlore.dev>
References: <64399@nixpkgs.nixlore.dev> <64399.patch.9c0915e88ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64399#discussion_r301212713
X-GitHub-Login: JohnAZoidberg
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

Why remove them?
