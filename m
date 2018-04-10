From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 10 Apr 2018 19:09:13 +0000
Message-ID: <28029.rc180536446@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc180535030@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc180535030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r180536446
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
> @@ -1,33 +1,45 @@
> [...]
> +# Remove unsupported flags.
>  if (( "${NIX_DEBUG:-0}" >= 1 )); then
> +  declare -A hardeningDisableMap=()
> +fi
> +for flag in @hardening_unsupported_flags@; do
> +  [[ -n ${hardeningEnableMap[$flag]} ]] || continue
> +  if (( "${NIX_DEBUG:-0}" >= 1 )); then
> +    hardeningDisableMap[$flag]=1

Oh, you're drawing a comparison to the loop over `allHardeningFlags` below.
