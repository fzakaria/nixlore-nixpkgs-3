From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Sun, 18 Mar 2018 10:09:28 +0000
Message-ID: <36621.rc175283587@nixpkgs.nixlore.dev>
In-Reply-To: <36621.patch.2137f5b7c086@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev> <36621.patch.2137f5b7c086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#discussion_r175283587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --replace 'CDLL(library_file)' \
> +                'CDLL("${libmediainfo}/lib/libmediainfo${stdenv.hostPlatform.extensions.sharedLibrary}")' \
> +      --replace 'CDLL("libmediainfo.0.dylib")' \
> +                'CDLL("${libmediainfo}/lib/libmediainfo.0${stdenv.hostPlatform.extensions.sharedLibrary}")' \
> +      --replace 'CDLL("libmediainfo.dylib")' \
> +                'CDLL("${libmediainfo}/lib/libmediainfo${stdenv.hostPlatform.extensions.sharedLibrary}")' \
> +      --replace 'CDLL("libmediainfo.so.0")' \
> +                'CDLL("${libmediainfo}/lib/libmediainfo${stdenv.hostPlatform.extensions.sharedLibrary}.0")'

Is `.0` necessary?
