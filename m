From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 23:52:01 +0000
Message-ID: <39464.rc184238261@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.50af975d8595@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.50af975d8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184238261
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1106,18 +1126,26 @@ fixupPhase() {
> [...]
> -    local flagsArray=(
> -        ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
> -        $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
> -        $installCheckFlags ${installCheckFlagsArray+"${installCheckFlagsArray[@]}"}
> -        ${installCheckTarget:-installcheck}
> -    )
> +    if [[ -z "${foundMakefile:-}" ]]; then
> +        echo "no Makefile or custom buildPhase, doing nothing"

I guess you meant installCheckPhase here?
