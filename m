From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 00:03:20 +0000
Message-ID: <32552.rc155965237@nixpkgs.nixlore.dev>
In-Reply-To: <32552.rc155964710@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.rc155964710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r155965237
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -30,88 +30,96 @@ assertExecutable() {
> [...]
>      # Note: extraFlagsArray is an array containing additional flags
>      # that may be set by --run actions.
>      # Silence warning about unexpanded extraFlagsArray:
>      # shellcheck disable=SC2016
> -    echo exec ${argv0:+-a \"$argv0\"} \""$original"\" \
> -         "$flagsBefore" '"${extraFlagsArray[@]}"' '"$@"' >> "$wrapper"
> +    printf "%s" "exec ${argv0:+-a ${argv0@Q}} ${original@Q}" >> "$wrapper"
> +    printWords "${flagsBefore[@]}" >> "$wrapper"

`printWords` is `echo -n` with a trailing space, there is no need for it here, just put `"${flagsBefore[@]}"` instead of `"$flagsBefore"`.
