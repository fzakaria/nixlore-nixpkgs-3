From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: remove bytecode from bin folder
Date: Sun, 10 Dec 2017 14:52:10 +0000
Message-ID: <32542.rc155950006@nixpkgs.nixlore.dev>
In-Reply-To: <32542.patch.d945b3e53b14@nixpkgs.nixlore.dev>
References: <32542@nixpkgs.nixlore.dev> <32542.patch.d945b3e53b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32542#discussion_r155950006
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -77,6 +83,13 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs [
> [...]
>      wrapPythonPrograms
> +  '' + lib.optionalString removeBinBytecode ''
> +    if [ -d "$out/bin" ]; then
> +      pushd "$out/bin"
> +      rm -rf __pycache__            # Python 3
> +      find . -name ".pyc" -delete   # Python 2
> +      popd
> +    fi

pushd/popd result in some surprising noise in the console. `-name .pyc` does not match anything. Could you use `rm -rf "$out/bin/__pycache__"` and `find "$out/bin" -type f -name "*.pyc" -delete` instead?
