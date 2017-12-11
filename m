From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 15:01:41 +0000
Message-ID: <32552.rc156096621@nixpkgs.nixlore.dev>
In-Reply-To: <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r156096621
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -30,88 +30,99 @@ assertExecutable() {
> [...]
> 
>      # Note: extraFlagsArray is an array containing additional flags
>      # that may be set by --run actions.
>      # Silence warning about unexpanded extraFlagsArray:
>      # shellcheck disable=SC2016
> -    echo exec ${argv0:+-a \"$argv0\"} \""$original"\" \
> -         "$flagsBefore" '"${extraFlagsArray[@]}"' '"$@"' >> "$wrapper"
> +    printf "%s" "exec ${argv0:+-a ${argv0@Q}} ${original@Q}" \

what is the purpose of using `printf "%s"` here? is it to avoid the extra `\n` that `echo` might give?
