From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 15 Aug 2017 18:52:32 +0000
Message-ID: <28029.rc133272454@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.ac4d74b6d9af@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.ac4d74b6d9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r133272454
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

Could we do `NIX_CC_WRAPPER_@infixSalt@_HARDENING_ENABLE`? For the sake of clean laying I've wanted to use the `NIX_CC_WRAPPER` prefix instead, so might as well start with a new environment variable. `add-flags.sh` can take care of dealing with the `@infixSalt@` part; it should be fairly easy to cargo cult.
