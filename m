From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Mon, 13 Feb 2017 09:54:04 +0000
Message-ID: <22585.rc100757204@nixpkgs.nixlore.dev>
In-Reply-To: <22585.rc100719249@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev> <22585.rc100719249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#discussion_r100757204
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -57,9 +57,12 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled"] // {
> [...]
> -  # patch python interpreter to write null timestamps when compiling python files
> -  # this way python doesn't try to update them when we freeze timestamps in nix store
> +
> +  # Determinism: The interpreter is patched to write null timestamps when compiling python files.
> +  # This way python doesn't try to update them when we freeze timestamps in nix store.
>    DETERMINISTIC_BUILD=1;
> +  # Determinism: We fix the hashes of str, bytes and datetime objects.
> +  PYTHONHASHSEED = 0;

I disagree. What is `nix-shell` used or designed for? For testing/building a package, or for building environments with certain packages? In my point of view its designed for the former, but its (mis)used a lot for the latter as well. If we are going to make changes for `nix-shell` then we should also unset `SOURCE_DATE_EPOCH` and likely a dozen other vars as well which will render it useless for the former use case.

In Nix 1.12 we have `nix run` which, if I am correct, shouldn't set such env vars (unfortunately it still does).
