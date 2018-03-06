From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 19:32:16 +0000
Message-ID: <28029.rc172633522@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc133272454@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc133272454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172633522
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

@Ericson2314 This still needs to be changed to `NIX_@infixSalt@_HARDENING_ENABLE` (under the assumption that we'll stick to the old name for now, rather than `NIX_CC_WRAPPER_HARDENING_ENABLE`), right?

I must confess that I haven't found the time to learn how your cross compiling changes work, though I hope to soon-ish. Of course "soon" for me probably translates to "in a couple eons" for most people, given my schedule as of late...
