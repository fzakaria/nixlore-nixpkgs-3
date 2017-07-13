From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 20:34:38 +0000
Message-ID: <27336.rc127323849@nixpkgs.nixlore.dev>
In-Reply-To: <27336.rc127316584@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.rc127316584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127323849
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -422,50 +421,55 @@ fi
> [...]
> -
> -    # a slightly hacky way to keep newline at the end
> -    content="$(cat "$input"; printf "%s" X)"
> -    content="${content%X}"
> +    local content
> +    # read returns non-0 on EOF, so we want read to fail
> +    if IFS='' read -r -N 0 content < "$input"; then
> +        echo "${FUNCNAME[0]}(): ERROR: File \"$input\" has null bytes, won't process" >&2

@dezgeg Woah. Well the manual is definitely wrong about that. We can use `mapfile` and carefully `printf` the missing null bytes, but I think that should be a followup PR.
