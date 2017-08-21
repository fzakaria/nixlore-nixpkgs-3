From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Newstyle setup vars
Date: Mon, 21 Aug 2017 20:24:45 +0000
Message-ID: <28448.rc134322730@nixpkgs.nixlore.dev>
In-Reply-To: <28448.patch.43e113739786@nixpkgs.nixlore.dev>
References: <28448@nixpkgs.nixlore.dev> <28448.patch.43e113739786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28448#discussion_r134322730
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -97,10 +97,12 @@ ccWrapper_addCVars () {
> [...]
> -    role="BUILD_"
> +    role='BUILD_'
> +    role_post='_FOR_BUILD'
>  else
>      export NIX_CC_WRAPPER_@infixSalt@_TARGET_HOST=1
> -    role=""
> +    role=''
> +    role_post=''

We could probably make this `'_FOR_HOST`, but I doubt that's necessary / I don't particularly want to deal with more native breakage.
