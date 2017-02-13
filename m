From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Mon, 13 Feb 2017 12:48:29 +0000
Message-ID: <22585.rc100785808@nixpkgs.nixlore.dev>
In-Reply-To: <22585.rc100719249@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev> <22585.rc100719249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#discussion_r100785808
X-GitHub-Login: Mic92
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

@FRidh I don't think every user is aware of this, so their needs to be a big warning somewhere. Somebody may use `nix-shell --command` in their own services/timer so this could make people vulnerable to hash collision attacks.
