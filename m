From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Mitigate Stack Clash
Date: Wed, 21 Jun 2017 19:13:29 +0000
Message-ID: <26750.rc123340682@nixpkgs.nixlore.dev>
In-Reply-To: <26750.patch.4150f5e8ba65@nixpkgs.nixlore.dev>
References: <26750@nixpkgs.nixlore.dev> <26750.patch.4150f5e8ba65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26750#discussion_r123340682
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -50,7 +50,11 @@ if [[ ! $hardeningDisable =~ "all" ]]; then
>            if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling bindnow >&2; fi
>            hardeningLDFlags+=('-z' 'now')
>            ;;
> -        *)
> +        stackcheck)
> +          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling bindnow >&2; fi

"enabling bindnow" is copied from above, I guess?
