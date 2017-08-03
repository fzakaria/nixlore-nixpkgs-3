From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Thu, 03 Aug 2017 23:53:25 +0000
Message-ID: <27672.rc131286288@nixpkgs.nixlore.dev>
In-Reply-To: <27672.rc131285373@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.rc131285373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r131286288
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -1,26 +1,41 @@
> [...]
> +do
> +  hardeningDisableMap[$flag]=1
> +done
>  
> -if [[ ! $hardeningDisable =~ "all" ]]; then
> -  if [[ -n "$NIX_DEBUG" ]]; then echo 'HARDENING: Is active (not completely disabled with "all" flag)' >&2; fi
> +if [[ -n "$NIX_DEBUG" ]]; then
> +  # shellcheck disable=SC2016

Ah it used to say `$hardeningDisabled` or whatever
