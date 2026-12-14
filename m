From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] c-blosc2: 3.5.0 -> 3.9.2, python3Packages.blosc2: 4.14.1 -> 4.17.0
Date: Mon, 14 Dec 2026 16:56:10 +0000
Message-ID: <591727.rc4916769712@nixpkgs.nixlore.dev>
In-Reply-To: <591727.patch.74aad7377d44@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev> <591727.patch.74aad7377d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727#discussion_r4916769712
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214165610.kUnJdh8ajfTwcDUwZwkdHd3-isEjj-AROpL-upjHUCg@z>

> diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
> @@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-nNwCWOgE+W/RQ+ms/Ov6EQp7DnZXlnYOHJZZWizzWew=";
>    };
>  
> +  patches = [
> +    # Fix heap buffer overflow in the ZFP compressors when the compressed
> +    # stream is smaller than the input but larger than the output buffer
> +    ./zfp-check-output-size.patch

Is upstream aware of this issue you are fixing here? `fetchpatch` is preferred if possible...
