From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CoreFoundation: use rpath to fix issues when using frameworks
Date: Thu, 31 Aug 2017 18:05:07 +0000
Message-ID: <27598.rc136407134@nixpkgs.nixlore.dev>
In-Reply-To: <27598.rc136397512@nixpkgs.nixlore.dev>
References: <27598@nixpkgs.nixlore.dev> <27598.rc136397512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27598#discussion_r136407134
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -145,6 +145,10 @@ if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ]; then
>              fi
>          done
>      done
> +
> +    if [ -n "${NIX_COREFOUNDATION_RPATH:-}" ]; then

I wrote this before the salts where added. Not sure if it really matters since it will only point to `/System/Library/Frameworks`, similar to the dyld path with `LD_DYLD_PATH`.
