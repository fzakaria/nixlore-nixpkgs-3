From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Wed, 04 Apr 2018 15:14:56 +0000
Message-ID: <37288.rc179178438@nixpkgs.nixlore.dev>
In-Reply-To: <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev> <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#discussion_r179178438
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
> @@ -21,14 +21,20 @@
> [...]
>    # Extra tar arguments
>  , extraArgs ? ""
> +  # Command used for compression
> +, compressCommand ? "pixz"
> +  # Extension for the compressed tarball
> +, compressionExtension ? ".xz"
> +  # extra inputs, like the compressor to use
> +, extraInputs ? [ pixz ]

Rather than this, `compressCommand` could just be `${pixz}/bin/pixz`?
