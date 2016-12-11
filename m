From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add runPhase function
Date: Sun, 11 Dec 2016 13:06:32 +0000
Message-ID: <21060.rc91855423@nixpkgs.nixlore.dev>
In-Reply-To: <21060.patch.5f5d18199903@nixpkgs.nixlore.dev>
References: <21060@nixpkgs.nixlore.dev> <21060.patch.5f5d18199903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21060#discussion_r91855423
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -857,28 +885,7 @@ genericBuild() {
> [...]
> -
> -        if [ -n "$tracePhases" ]; then
> -            echo
> -            echo "@ phase-succeeded $out $curPhase"
> -        fi
> -
> -        stopNest
> +        runPhase $curPhase

Maybe add quotes here.
