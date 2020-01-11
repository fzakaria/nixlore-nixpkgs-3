From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: fix on darwin; provide gflags
Date: Sat, 11 Jan 2020 20:46:52 +0000
Message-ID: <77451.rc365541299@nixpkgs.nixlore.dev>
In-Reply-To: <77451.rc365486400@nixpkgs.nixlore.dev>
References: <77451@nixpkgs.nixlore.dev> <77451.rc365486400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77451#discussion_r365541299
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -20,9 +20,18 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
> +  propagatedBuildInputs = [ gflags ];
> +
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ]
> +    ++ lib.optional stdenv.isDarwin "-DCMAKE_POLICY_DEFAULT_CMP0068=NEW";

Well, from what I read [1], the new behaviour expects us to make a decision about the "BUILD_WITH_INSTALL_NAME_DIR". Let's not touch this in this PR.

[1] https://gitlab.kitware.com/cmake/cmake/commit/68c6ffde9f61814cce14779e95bf0ef90a2b5a12
