From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Wed, 16 Jan 2019 21:51:48 +0000
Message-ID: <49270.rc248464347@nixpkgs.nixlore.dev>
In-Reply-To: <49270.rc228727231@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.rc228727231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r248464347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -32,15 +58,24 @@ stdenv.mkDerivation rec {
> [...]
> +        binary = "pinentry-" + flavourInfo.${f}.bin;
> +        outputVar = "$" + f;
> +      in ''
> +        moveToOutput bin/${binary} ${outputVar}
> +        ln -sf ${outputVar}/bin/${binary} ${outputVar}/bin/pinentry
> +      ''))
> +    + ''
> +      ln -sf ${head flavours}/bin/pinentry-${flavourInfo.${head flavours}.bin} $out/bin/pinentry

Maybe we could even use placeholder now.
