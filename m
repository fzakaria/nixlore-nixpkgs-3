From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CoreFoundation: use rpath to fix issues when using frameworks
Date: Thu, 31 Aug 2017 23:26:18 +0000
Message-ID: <27598.rc136471425@nixpkgs.nixlore.dev>
In-Reply-To: <27598.rc136397512@nixpkgs.nixlore.dev>
References: <27598@nixpkgs.nixlore.dev> <27598.rc136397512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27598#discussion_r136471425
X-GitHub-Login: Ericson2314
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

Oh, my bad @LnL7. I thought this was from the PR you just merged in the last 24 hours, and never double checked!

That it's analogous to `LD_DYLD_PATH` makes perfect sense :)
