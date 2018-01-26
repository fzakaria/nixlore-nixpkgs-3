From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Fri, 26 Jan 2018 01:11:01 +0000
Message-ID: <28029.rc164013546@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc133270171@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc133270171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r164013546
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -1,32 +1,42 @@
> [...]
>  
> -declare -A hardeningDisableMap
> +declare -A hardeningDisableMap=()
> +declare -A hardeningEnableMap=()
>  
> -# Intentionally word-split in case 'hardeningDisable' is defined in Nix. The
> +# Create table of unsupported flags for this toolchain.
> +for flag in @hardening_unsupported_flags@; do

Sounds good, will do :+1:
