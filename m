From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Wed, 20 Sep 2017 16:47:52 +0000
Message-ID: <29396.rc140027226@nixpkgs.nixlore.dev>
In-Reply-To: <29396.rc139278873@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.rc139278873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r140027226
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binutils-wrapper/setup-hook.sh b/pkgs/build-support/binutils-wrapper/setup-hook.sh
> @@ -0,0 +1,63 @@
> [...]
> +#
> +# See comments in cc-wrapper's setup hook. This works exactly the same way.
> +
> +binutilsWrapper_addLDVars () {
> +    case $depOffset in
> +        -1) local role='BUILD_' ;;
> +        0)  local role='' ;;
> +        1)  local role='TARGET_' ;;

Cc-wrapper already has that, I guess I'll leave it as consistent anticipation.
