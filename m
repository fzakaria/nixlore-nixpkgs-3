From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Sat, 24 Nov 2018 01:18:52 +0000
Message-ID: <49915.rc236029099@nixpkgs.nixlore.dev>
In-Reply-To: <49915.rc236009257@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev> <49915.rc236009257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#discussion_r236029099
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  buildInputs = [ boost ];
> +  nativeBuildInputs = [ cmake ragel python27 ];
> +
> +  cmakeFlags = [
> +    "-DFAT_RUNTIME=ON"
> +    "-DBUILD_AVX512=ON"
> +    "-DBUILD_STATIC_AND_SHARED=ON"

I understand that -DBUILD_SHARED_LIBS=ON and -DBUILD_STATIC_LIBS=ON side by side is more readable, but it don't produce static libraries in this case. Their CMakeFIle looks pretty non-standard.
