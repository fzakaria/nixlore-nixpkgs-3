From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-ide: init at 1.4.326
Date: Wed, 11 Nov 2026 03:59:25 +0000
Message-ID: <585502.rc4533843854@nixpkgs.nixlore.dev>
In-Reply-To: <585502.patch.c7950c3b3a72@nixpkgs.nixlore.dev>
References: <585502@nixpkgs.nixlore.dev> <585502.patch.c7950c3b3a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585502#discussion_r4533843854
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111035925.8fFrTeFR55xlQfGGG9ipzVpgu2caWFdzfHeBmrbySDs@z>

> diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +      arch = selectSystem {
> +        x86_64-linux = "amd64";
> +        aarch64-linux = "arm64";
> +      };
> +    in
> +    fetchurl {
> +      url = "https://github.com/stablyai/orca/releases/download/v${finalAttrs.version}/orca-ide_${finalAttrs.version}_${arch}.deb";

Why not build from source?
