From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 20:01:18 +0000
Message-ID: <27336.rc127316584@nixpkgs.nixlore.dev>
In-Reply-To: <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127316584
X-GitHub-Login: dezgeg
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

`substitute` is documented to work on binaries in the manual:
> It supports performing substitutions on binary files (such as executables), though there you’ll probably want to make sure that the replacement string is as long as the replaced string.
