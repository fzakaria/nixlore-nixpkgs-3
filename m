From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Wed, 15 Apr 2020 18:37:13 +0000
Message-ID: <84824.rc409052652@nixpkgs.nixlore.dev>
In-Reply-To: <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r409052652
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -1,60 +1,68 @@
> [...]
>    buildInputs = [ zlib ];
> -  configureFlags = if buildProtobuf == null then [] else [ "--with-protoc=${buildProtobuf}/bin/protoc" ];
>  
>    enableParallelBuilding = true;
> -
>    doCheck = true;
>  
>    dontDisableStatic = true;

This option is only applicable to the default `configurePhase`:
https://github.com/NixOS/nixpkgs/blob/2ef110ae64a96c0d16df86f8390cfe0af7ff45dc/pkgs/stdenv/generic/setup.sh#L981-L986

I would check if static libraries are still present and remove this line. In fact we should compare what files are present in the old build result vs the new.
