From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 30 Jul 2018 07:35:17 +0000
Message-ID: <27672.rc206037445@nixpkgs.nixlore.dev>
In-Reply-To: <27672.patch.42f35503b56e@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.patch.42f35503b56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r206037445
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

This appears to be setting the variables unconditionally, which broke #6688 (standalone `clang++`). I'm not sure what the exact interactions here are but `nix run nixpkgs.clang` can't find the C++ standard library headers and I've tracked it down to this variable assignment.
