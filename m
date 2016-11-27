From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [wip] nodejs: building and paxmarking mksnapshot in preBuild
Date: Sun, 27 Nov 2016 10:37:36 +0000
Message-ID: <20727.rc89687131@nixpkgs.nixlore.dev>
In-Reply-To: <20727.rc89669066@nixpkgs.nixlore.dev>
References: <20727@nixpkgs.nixlore.dev> <20727.rc89669066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20727#discussion_r89687131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -48,6 +48,9 @@ in
>      preBuild = optionalString stdenv.isDarwin ''
>        sed -i -e "s|tr1/type_traits|type_traits|g" \
>        -e "s|std::tr1|std|" src/util.h
> +    '' + ''
> +      make -j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES} -C $out mksnapshot

I don't think there's a way, except to copy and edit [that line from stdenv](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L702) or similar.
