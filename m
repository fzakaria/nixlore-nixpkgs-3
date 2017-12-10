From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Sun, 10 Dec 2017 23:53:54 +0000
Message-ID: <32552.rc155964992@nixpkgs.nixlore.dev>
In-Reply-To: <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r155964992
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -30,88 +30,98 @@ assertExecutable() {
> [...]
> +            echo "set +u" >> "$wrapper"
>              echo "$command" >> "$wrapper"
> -        elif [[ ("$p" == "--suffix") || ("$p" == "--prefix") ]]; then
> -            varName="${params[$((n + 1))]}"
> -            separator="${params[$((n + 2))]}"
> -            value="${params[$((n + 3))]}"
> -            n=$((n + 3))
> +            echo "set -u" >> "$wrapper"

And closing `set -u` here
