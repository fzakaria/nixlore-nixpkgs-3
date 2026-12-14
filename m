From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] c-blosc2: 3.5.0 -> 3.7.0, python3Packages.blosc2: 4.14.1 -> 4.16.0
Date: Mon, 14 Dec 2026 19:28:28 +0000
Message-ID: <591727.rc4918924491@nixpkgs.nixlore.dev>
In-Reply-To: <591727.rc4916769712@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev> <591727.rc4916769712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727#discussion_r4918924491
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214192828.K1SbIqnWiUA54qA0vvVOau8raHUIXy1Mox3-u5eQNno@z>

> diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
> @@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-nNwCWOgE+W/RQ+ms/Ov6EQp7DnZXlnYOHJZZWizzWew=";
>    };
>  
> +  patches = [
> +    # Fix heap buffer overflow in the ZFP compressors when the compressed
> +    # stream is smaller than the input but larger than the output buffer
> +    ./zfp-check-output-size.patch

That isn't mine, I took it from #591157 - but I see the corresponding upstream PR https://github.com/Blosc/c-blosc2/pull/888 is now merged and included in 3.8.0+, however I definitely don't have the time to do another \nixpkgs-review` for a re-bump. If someone else wants to push another bump onto this branch, be my guest.
