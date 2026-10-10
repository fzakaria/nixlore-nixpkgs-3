From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 10 Oct 2026 16:44:45 +0000
Message-ID: <572500.rc4238389528@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.95ad44edf0d1@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.95ad44edf0d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4238389528
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010164445.cv1oRFaVbjUgZMsIq1ymJC-q5yUH4LJiCAjfStrH2qo@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -28,42 +31,67 @@ let
> [...]
> +  buildInputs = [ openssl ];
> +
> +  # Use the system OpenSSL rather than building the vendored openssl-src
> +  env.OPENSSL_NO_VENDOR = 1;
>  
> -  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
> +  # cmake is only needed by the zlib-ng build of libz-sys
> +  dontUseCmakeConfigure = true;

`cmake` is required because `libz-sys` builds its bundled zlib-ng with it; system zlib is not used. `dontUseCmakeConfigure` stops the cmake setup hook from trying to configure this package, which is built with the upstream Makefile.
