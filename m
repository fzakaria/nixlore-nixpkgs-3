From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 21:04:32 +0000
Message-ID: <28029.rc172659068@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc172658211@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc172658211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172659068
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -1,33 +1,45 @@
> [...]
> -# Intentionally word-split in case 'hardeningDisable' is defined in Nix.
> -for flag in ${hardeningDisable[@]:-IGNORED_KEY} @hardening_unsupported_flags@
> -do
> -  hardeningDisableMap[$flag]=1
> +# Intentionally word-split in case 'NIX_HARDENING_ENABLE' is defined in Nix. The
> +# array expansion also prevents undefined variables from causing trouble with
> +# `set -u`.
> +for flag in ${NIX_HARDENING_ENABLE-}; do

> `s/NIX_/NIX_@infixSalt@_/`

Working on that now.

> And the the corresponding add-flags.sh change I mentioned before.

Oh, I modified `pkgs/build-support/bintools-wrapper/add-flags.sh`. Do I want to modify both add-flags? I guess, with the split vars approach, I'd want to put the respective var name in each.
