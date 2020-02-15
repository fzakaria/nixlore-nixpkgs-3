From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ogdf: init at 2020.02
Date: Sat, 15 Feb 2020 15:41:27 +0000
Message-ID: <80143.rc379838681@nixpkgs.nixlore.dev>
In-Reply-To: <80143.patch.7f32c5ab381d@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev> <80143.patch.7f32c5ab381d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143#discussion_r379838681
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  hardeningDisable = [ "all" ];
> +  nativeBuildInputs = [ cmake doxygen ];
> +  cmakeFlags = [ "-DOGDF_WARNING_ERRORS=OFF"
> +                 "-DCMAKE_CXX_FLAGS=-fPIC"
> +               ];
> +
> +  meta = {

Please use ```with stdenv.lib;```.
