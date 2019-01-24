From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: patch missing mimetype database
Date: Thu, 24 Jan 2019 08:45:00 +0000
Message-ID: <54377.rc250508409@nixpkgs.nixlore.dev>
In-Reply-To: <54377.rc250414720@nixpkgs.nixlore.dev>
References: <54377@nixpkgs.nixlore.dev> <54377.rc250414720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54377#discussion_r250508409
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -56,6 +57,10 @@ stdenv.mkDerivation rec {
>      substituteInPlace misc/cgo/testcarchive/carchive_test.go \
>        --replace '#!/usr/bin/env bash' '#!${stdenv.shell}'
>  
> +    # Patch the mimetype database location which is missing on NixOS.
> +    substituteInPlace src/mime/type_unix.go \
> +      --replace '/etc/mime.types' '${mailcap}/etc/mime.types'

According to #50987 mime-types is outdated, so I used this instead.
