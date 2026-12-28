From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waytrogen: fix shell completion paths
Date: Mon, 28 Dec 2026 21:06:40 +0000
Message-ID: <608410.rc5078856152@nixpkgs.nixlore.dev>
In-Reply-To: <608410.patch.9be34a0c32af@nixpkgs.nixlore.dev>
References: <608410@nixpkgs.nixlore.dev> <608410.patch.9be34a0c32af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608410#discussion_r5078856152
X-GitHub-Login: NickCao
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

Should probably use `$releaseDir`
