From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Tue, 12 May 2020 09:51:30 +0000
Message-ID: <86957.rc423608484@nixpkgs.nixlore.dev>
In-Reply-To: <86957.rc423365927@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev> <86957.rc423365927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#discussion_r423608484
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -12,25 +12,31 @@
> [...]
>    buildInputs = [ bzip2 zlib snappy zeromq lz4 ];
>  
>    nativeBuildInputs = [ pkg-config packr ];
>  
> +  buildFlagsArray = ''
> +    -ldflags=
> +       -X github.com/trezor/blockbook/common.version=${version}
> +       -X github.com/trezor/blockbook/common.gitcommit=${commit}

Let's keep it that way then. It looks nice.
