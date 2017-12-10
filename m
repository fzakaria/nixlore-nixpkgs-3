From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Sun, 10 Dec 2017 23:42:54 +0000
Message-ID: <32552.rc155964710@nixpkgs.nixlore.dev>
In-Reply-To: <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r155964710
X-GitHub-Login: Ericson2314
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

This quotes, unlike before.
