From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Tue, 03 Apr 2018 12:57:58 +0000
Message-ID: <37288.rc178813943@nixpkgs.nixlore.dev>
In-Reply-To: <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev> <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#discussion_r178813943
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
> @@ -21,14 +21,23 @@
> [...]
> +  # Command used for compression
> +, compressionCommand ? "pixz"
> +  # Extension for the compressed tarball
> +, compressionExtension ? ".xz"
> +  # extra inputs, like the compressor to use
> +, extraInputs ? [ pixz ]
> +  # flags passed to the compressor
> +, compressorFlags ? ""

Maybe drop compressorFlags and just pass `yourcmd -abc` as the command, instead of as a separate parameter. This simplifies the calling code and we don't do anything special at all with the arguments anyway. Beyond this, which is a minor nit, this LGTM.
