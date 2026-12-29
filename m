From: "ihatemicroslop" <ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waytrogen: fix shell completion paths
Date: Tue, 29 Dec 2026 09:36:47 +0000
Message-ID: <608410.rc5084193760@nixpkgs.nixlore.dev>
In-Reply-To: <608410.rc5078856152@nixpkgs.nixlore.dev>
References: <608410@nixpkgs.nixlore.dev> <608410.rc5078856152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608410#discussion_r5084193760
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
> @@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      hash = "sha256-5XgajiMJpiy7OzsrrsKwxC4dstvSj5JDU3Iw0zOnfMM=";
>    };
> +  postPatch = ''
> +    substituteInPlace src/meson.build \
> +    --replace-fail "'target' / 'completions'" "'target' / 'release' / 'completions'"

there is no cargoinstallhook here since it builds with meson, so there's no $releaseDir
