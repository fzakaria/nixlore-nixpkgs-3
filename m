From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 23:31:06 +0000
Message-ID: <378092.rc1936446770@nixpkgs.nixlore.dev>
In-Reply-To: <378092.r2585316508@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev> <378092.r2585316508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#discussion_r1936446770
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130233106.7zzst0MwfkYI1nHSxc75YchsB-L1K90EWztsbx4O70Q@z>

> diff --git a/pkgs/applications/blockchains/snarkos/default.nix b/pkgs/applications/blockchains/snarkos/default.nix
> @@ -10,56 +10,36 @@
> [...]
>      description = "Decentralized Operating System for Zero-Knowledge Applications";
> -    homepage = "https://snarkos.org";
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [ happysalada ];
> -    platforms = platforms.unix;
> +    homepage = "https://github.com/provableHQ/snarkOS";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.happysalada ];

```suggestion
    maintainers = lib.maintainers; [ happysalada ];
```
In this case, it's better to use `with` to make it easier to maintain the `maintainers` field.
