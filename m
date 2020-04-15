From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Wed, 15 Apr 2020 18:27:35 +0000
Message-ID: <84824.rc409046843@nixpkgs.nixlore.dev>
In-Reply-To: <84824.rc409044020@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.rc409044020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r409046843
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -1,60 +1,68 @@
> [...]
> +    + lib.optionalString stdenv.isDarwin ''
> +      substituteInPlace src/google/protobuf/testing/googletest.cc \
> +      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
> +      '';
>  
> +  nativeBuildInputs = [ cmake ];
>    buildInputs = [ zlib ];
> -  configureFlags = if buildProtobuf == null then [] else [ "--with-protoc=${buildProtobuf}/bin/protoc" ];

I believe so. protobuf builds protoc but doesn't actually use it as part of the build, it appears someone misread the instructions for cross compiling projects that depend on protobuf as directions for cross-compiling protobuf. But I'll run the build one more time to be sure.
