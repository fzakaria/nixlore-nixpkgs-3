From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.10.1 -> 0.12.1
Date: Wed, 28 Dec 2016 16:09:04 +0000
Message-ID: <21469.rc94048805@nixpkgs.nixlore.dev>
In-Reply-To: <21469.patch.4a6918a93b25@nixpkgs.nixlore.dev>
References: <21469@nixpkgs.nixlore.dev> <21469.patch.4a6918a93b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21469#discussion_r94048805
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
> @@ -40,7 +44,178 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      mkdir -p $out/bin
> -    mv bin/* $out/bin
> +    mv bin/* $out/bin # */
> +  '';
> +
> +  passthru.updateScript = writeScript "update-packer" ''
> +    #!${bash}/bin/bash

why don't use https://github.com/kamilchm/go2nix?
