From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-lang: 3.4.0 -> 4.5.0
Date: Fri, 01 Jan 2027 11:51:26 +0000
Message-ID: <588521.rc5116382226@nixpkgs.nixlore.dev>
In-Reply-To: <588521.rc5080694697@nixpkgs.nixlore.dev>
References: <588521@nixpkgs.nixlore.dev> <588521.rc5080694697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588521#discussion_r5116382226
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leo-lang/package.nix b/pkgs/by-name/le/leo-lang/package.nix
> @@ -12,23 +13,34 @@
> [...]
> +    openssl
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl ];
>  
> -  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl ];
> +  preCheck = ''
> +    export RUST_LOG=debug
> +    export HOME=$TMPDIR

Thanks! Replaced the manual `HOME` export with `writableTmpDirAsHomeHook` in `nativeCheckInputs`. Also updated Leo to 4.5.0.
