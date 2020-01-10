From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: fix on darwin; provide gflags
Date: Fri, 10 Jan 2020 21:17:57 +0000
Message-ID: <77451.rc365433948@nixpkgs.nixlore.dev>
In-Reply-To: <77451.rc365399142@nixpkgs.nixlore.dev>
References: <77451@nixpkgs.nixlore.dev> <77451.rc365399142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77451#discussion_r365433948
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -20,9 +20,18 @@ stdenv.mkDerivation rec {
> [...]
> +    # The file in question is specific to bazel and does not influence the build result.
> +    rm BUILD
> +  '';
> +
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
> +  buildInputs = [ gflags ];

Thanks for noticing.
