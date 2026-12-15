From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broot: 1.61.0 -> 1.63.0, drop libgit2, zlib and pkg-config
Date: Tue, 15 Dec 2026 12:54:22 +0000
Message-ID: <602704.rc4929691305@nixpkgs.nixlore.dev>
In-Reply-To: <602704.patch.756789daf506@nixpkgs.nixlore.dev>
References: <602704@nixpkgs.nixlore.dev> <602704.patch.756789daf506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602704#discussion_r4929691305
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215125422.gFTL_vKIQndXI4ArM6UgqE3uMj9-W8IvqhLxBFuiNcQ@z>

> diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
> @@ -44,6 +38,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --replace-fail "#version" "${finalAttrs.version}"
>    '';
>  
> +  preCheck = ''
> +    # tilde_tokens test expands `~` only when $HOME exists
> +    export HOME=$(mktemp -d)

use `writableTmpDirAsHomeHook` in `nativeCheckInputs`
