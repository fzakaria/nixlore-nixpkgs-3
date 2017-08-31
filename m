From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CoreFoundation: use rpath to fix issues when using frameworks
Date: Thu, 31 Aug 2017 17:26:50 +0000
Message-ID: <27598.rc136397512@nixpkgs.nixlore.dev>
In-Reply-To: <27598.patch.92652b4d79cf@nixpkgs.nixlore.dev>
References: <27598@nixpkgs.nixlore.dev> <27598.patch.92652b4d79cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27598#discussion_r136397512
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

Oh, I missed this before, but this should have probably done the `@infixSalt@` thing, to support darwin->darwin cross compilation where the path may not be the same.
