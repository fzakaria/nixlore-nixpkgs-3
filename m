From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Mon, 24 Apr 2017 14:55:17 +0000
Message-ID: <24944.rc112968340@nixpkgs.nixlore.dev>
In-Reply-To: <24944.rc112959817@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.rc112959817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r112968340
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -32,26 +36,20 @@ makeWrapper() {
> [...]
> +        elif [[ "$p" == "--run" ]]; then
>              command="${params[$((n + 1))]}"
>              n=$((n + 1))
>              echo "$command" >> "$wrapper"
> -        fi
> -
> -        if test "$p" = "--suffix" -o "$p" = "--prefix"; then
> +        elif [[ ("$p" == "--suffix") || ("$p" == "--prefix") ]]; then

I am not talking about rebuilds. I'm talking about the size of the patch that constitutes this PR i.e. the diff you're suggesting be committed to Nixpkgs.
