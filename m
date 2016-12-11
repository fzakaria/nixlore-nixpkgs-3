From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add runPhase function
Date: Sun, 11 Dec 2016 13:17:45 +0000
Message-ID: <21060.rc91855638@nixpkgs.nixlore.dev>
In-Reply-To: <21060.rc91855370@nixpkgs.nixlore.dev>
References: <21060@nixpkgs.nixlore.dev> <21060.rc91855370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21060#discussion_r91855638
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -832,6 +832,34 @@ showPhaseHeader() {
> [...]
> +    showPhaseHeader "$phase"
> +    dumpVars
> +
> +    # Evaluate the variable named $phase if it exists, otherwise the
> +    # function named $phase.
> +    eval "${!phase:-$phase}"
> +
> +    if [ "$curPhase" = unpackPhase ]; then

I guess `$curPhase` is global and this is only called from a single place (where `$phase == $curPhase`)..
