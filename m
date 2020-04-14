From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: build on darwin
Date: Tue, 14 Apr 2020 01:10:23 +0000
Message-ID: <85187.rc407807301@nixpkgs.nixlore.dev>
In-Reply-To: <85187.patch.80abe04a7643@nixpkgs.nixlore.dev>
References: <85187@nixpkgs.nixlore.dev> <85187.patch.80abe04a7643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85187#discussion_r407807301
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/miniserve/default.nix b/pkgs/tools/misc/miniserve/default.nix
> @@ -1,28 +1,36 @@
> [...]
>    cargoSha256 = "0ypxv9wqcnjxjdrvdparddpssrarnifr43dq7kcr4l3fd1anl40a";
>  
>    RUSTC_BOOTSTRAP = 1;
>  
> -  nativeBuildInputs = [ cmake pkg-config zlib ];
> -  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ pkg-config zlib ];
> +  buildInputs = stdenv.lib.optionals (!stdenv.isDarwin) [ openssl ]

```suggestion
  buildInputs = if stdenv.isDarwin then [ Security ] else [ openssl ];
```
