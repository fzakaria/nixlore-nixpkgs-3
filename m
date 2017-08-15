From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 15 Aug 2017 19:26:43 +0000
Message-ID: <28029.rc133280360@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc133272454@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc133272454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r133280360
X-GitHub-Login: Ericson2314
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

@edolstra it's so we can have multiple cc-wrappers that don't conflict for cross compilation. I left a bunch of comments in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/setup-hook.sh and https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/add-flags.sh
