From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.2.3 -> 7.0.0
Date: Sun, 03 May 2020 06:36:37 +0000
Message-ID: <84454.rc419056445@nixpkgs.nixlore.dev>
In-Reply-To: <84454.rc404263377@nixpkgs.nixlore.dev>
References: <84454@nixpkgs.nixlore.dev> <84454.rc404263377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84454#discussion_r419056445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -27,20 +27,30 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    cp -r * $pslibs
> +
> +	  rm $pslibs/libcrypto.so.1.0.0
> +	  rm $pslibs/libssl.so.1.0.0
> +
> +	  patchelf --replace-needed libcrypto.so.1.0.0 libcrypto.so.1.1 $pslibs/libmi.so
> +	  patchelf --replace-needed libssl.so.1.0.0 libssl.so.1.1 $pslibs/libmi.so

Nevertheless the patchelf code needs to be hidden behind a `optionalString !stdenv.isDarwin` flag.
