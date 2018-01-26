From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Fri, 26 Jan 2018 00:58:26 +0000
Message-ID: <28029.rc164011997@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc133272454@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc133272454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r164011997
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -1,32 +1,42 @@
> [...]
> +
> +# Intentionally word-split in case 'NIX_HARDENING_ENABLE' is defined in Nix. The
>  # array expansion also prevents undefined variables from causing trouble with
>  # `set -u`.
> -for flag in ${hardeningDisable[@]} @hardening_unsupported_flags@
> -do
> -  hardeningDisableMap[$flag]=1
> +for flag in ${NIX_HARDENING_ENABLE-}; do

Will do.
