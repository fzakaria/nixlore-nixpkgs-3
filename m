From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Mon, 13 Feb 2017 03:22:38 +0000
Message-ID: <22585.rc100719249@nixpkgs.nixlore.dev>
In-Reply-To: <22585.patch.dd3a501a4ba2@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev> <22585.patch.dd3a501a4ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#discussion_r100719249
X-GitHub-Login: edanaher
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

This only applies to the build process, right?  I assume that the actual scripts will still run with random hash seeds; but we don't want to accidentally open up NixOS to [hash collision attacks](http://www.kb.cert.org/vuls/id/903934)
