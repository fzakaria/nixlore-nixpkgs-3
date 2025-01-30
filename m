From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 20:41:01 +0000
Message-ID: <378092.rc1936251010@nixpkgs.nixlore.dev>
In-Reply-To: <378092.rc1936137345@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev> <378092.rc1936137345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#discussion_r1936251010
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130204101.uQZD_i15QBNEGN7OlXihutYVXf1AZxZONJcMMDXcgFY@z>

> diff --git a/pkgs/applications/blockchains/snarkos/default.nix b/pkgs/applications/blockchains/snarkos/default.nix
> @@ -1,62 +1,30 @@
> [...]
> -  #   "--skip=rpc::rpc::tests::test_send_transaction_large"
> -  #   # flaky test
> -  #   "--skip=helpers::block_requests::tests::test_block_requests_case_2ca"
> -  # ];
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security curl ];
>  
>    meta = with lib; {

To avoid name conflicts and namespace pollution, the whole `with` attrset does not need `lib`.
