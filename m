From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: fix on darwin
Date: Wed, 15 Nov 2017 02:56:24 +0000
Message-ID: <31650.rc151023150@nixpkgs.nixlore.dev>
In-Reply-To: <31650.patch.590cdf0fb04a@nixpkgs.nixlore.dev>
References: <31650@nixpkgs.nixlore.dev> <31650.patch.590cdf0fb04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31650#discussion_r151023150
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -28,7 +29,9 @@ in stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>    separateDebugInfo = stdenv.isLinux;
>  
> -  buildInputs = [ cmake curl ];
> +  buildInputs = [ cmake curl ]
> +    ++ lib.optionals stdenv.isDarwin
> +         (with darwin.apple_sdk.frameworks; [ CoreAudio AudioToolbox ]);

I suppose we could do this, or just conditionally disable those SDKs. I think it's for Amazon Lex and Polly or something like that.
