From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 30 Jul 2018 07:36:33 +0000
Message-ID: <27672.rc206037754@nixpkgs.nixlore.dev>
In-Reply-To: <27672.rc206037445@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.rc206037445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r206037754
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -1,37 +1,112 @@
> [...]
> +        local outputVar="${firstPre}@infixSalt@_${varname}"
> +        local delimiter=''
> +        if [[ -n "${!outputVar:-}" && -n "${!inputVar:-}" ]]; then
> +            delimiter=' '
> +        fi
> +        # Easiest to just do this to deal with either the input or (old) output.
> +        set +u
> +        export ${outputVar}+="${delimiter}${!inputVar}"

Probably the right fix is to use `${NIX_CXXSTDLIB_COMPILE:-@default_cxx_stdlib_compile@}` instead of `${NIX_CXXSTDLIB_COMPILE-@default_cxx_stdlib_compile@}`, in `cc-wrapper.sh` to treat the empty variable the same way as if it was uninitialized, IIRC.

**EDIT**: opened as #44221.
