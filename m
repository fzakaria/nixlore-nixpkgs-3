From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Sun, 19 Feb 2017 13:33:05 +0000
Message-ID: <22585.rc101917627@nixpkgs.nixlore.dev>
In-Reply-To: <22585.rc100719249@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev> <22585.rc100719249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#discussion_r101917627
X-GitHub-Login: dezgeg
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

Also there is the `nix-shell -i` shebang feature for which the Nix documentation even includes a Python example.
