From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 15 Aug 2017 19:21:39 +0000
Message-ID: <28029.rc133279123@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc133272454@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc133272454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r133279123
X-GitHub-Login: edolstra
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

What is `infixSalt`? I've never seen it before, but all of a sudden Nixpkgs has dozens of references to it...
