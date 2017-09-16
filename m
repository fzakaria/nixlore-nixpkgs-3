From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Sat, 16 Sep 2017 05:18:49 +0000
Message-ID: <29396.rc139278873@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r139278873
X-GitHub-Login: orivej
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

Where may `depOffset` be set to 1? I find only places where it is set to -1 or 0.
