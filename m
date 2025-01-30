From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 20:34:21 +0000
Message-ID: <378092.rc1936244065@nixpkgs.nixlore.dev>
In-Reply-To: <378092.rc1936137345@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev> <378092.rc1936137345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#discussion_r1936244065
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130203421.7gkYKtAEnmfYQy6-0XCcqZOmaAoQnOQkbX0tjCzV6V0@z>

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

ok, I will remove it, but to understand, why are you avoiding `with` expressions?
