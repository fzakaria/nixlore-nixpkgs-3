From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-tools: 3.0.12 -> 3.5.13
Date: Thu, 28 Sep 2017 12:20:31 +0000
Message-ID: <29884.rc141601494@nixpkgs.nixlore.dev>
In-Reply-To: <29884.rc141584138@nixpkgs.nixlore.dev>
References: <29884@nixpkgs.nixlore.dev> <29884.rc141584138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29884#discussion_r141601494
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
> @@ -22,28 +25,23 @@ buildGoPackage rec {
> [...]
> -      mv go/bin/main $bin/bin/${t}
> -  ''
> -  ) tools) + ''  
> -    rm -r go/bin
> +  buildPhase = ''
> +    runHook preBuild
> +    ${stdenv.lib.concatMapStrings (t: ''
> +      go build -o "$bin/bin/${t}" -tags ssl -ldflags "-s -w" $goPackagePath/${t}/main

AFAIK Go packages do not refer to the Go compiler even with symbols and debug info. I have just built this package without `-ldflags "-s -w"`.
