From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: init at 1.0.1
Date: Fri, 09 Aug 2019 11:14:36 +0000
Message-ID: <66358.rc312433995@nixpkgs.nixlore.dev>
In-Reply-To: <66358.patch.6a8bc3fe558e@nixpkgs.nixlore.dev>
References: <66358@nixpkgs.nixlore.dev> <66358.patch.6a8bc3fe558e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66358#discussion_r312433995
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openxr-loader/default.nix b/pkgs/development/libraries/openxr-loader/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p "$layers/share"
> +    mv "$out/share/openxr" "$layers/share"
> +    mkdir -p "$layers/lib"
> +    mv "$out/lib/libXrApiLayer"* "$layers/lib"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Khronos OpenXR loader";

Please consider adding a ```homepage```.
