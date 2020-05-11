From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Mon, 11 May 2020 23:43:41 +0000
Message-ID: <86957.rc423381332@nixpkgs.nixlore.dev>
In-Reply-To: <86957.rc423365927@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev> <86957.rc423365927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#discussion_r423381332
X-GitHub-Login: 1000101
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

Yes we could, but the reason I decided not to drop it is this:
![image](https://user-images.githubusercontent.com/791309/81622297-e57f9800-93f0-11ea-87d0-4711ae310023.png)

It results in a link which points straight to upstream, to that very commit, which I thought is kinda neat.

But you're right that automation/upgrade process would be easier if we leave out the commit version. That being said, upstream releases are quite sparse.
