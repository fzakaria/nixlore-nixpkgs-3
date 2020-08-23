From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sun, 23 Aug 2020 19:34:00 +0000
Message-ID: <83321.rc475256344@nixpkgs.nixlore.dev>
In-Reply-To: <83321.rc475246644@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.rc475246644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r475256344
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh b/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh
> @@ -0,0 +1,33 @@
> [...]
> +
> +storeWrapperArgsHook() {
> +    # Store the arguments for use by other derivations
> +    # and the python interpreter derivation.
> +    echo "Executing propagateWrapperArgsHook"
> +
> +    mkdir -p "$out/nix-support"
> +    if [ ''${#qtWrapperArgs[@]} -ne 0 ]; then

Nope, I must have forgot to remove it once I moved the code to an external hook. Thanks.
