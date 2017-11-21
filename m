From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv setup: Always use both propagated files
Date: Tue, 21 Nov 2017 06:07:12 +0000
Message-ID: <31775.rc152185856@nixpkgs.nixlore.dev>
In-Reply-To: <31775.rc152154154@nixpkgs.nixlore.dev>
References: <31775@nixpkgs.nixlore.dev> <31775.rc152154154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31775#discussion_r152185856
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -302,9 +302,9 @@ runHook addInputsHook
>  
>  # Recursively find all build inputs.
>  findInputs() {
> -    local pkg="$1"
> -    local var="$2"
> -    local propagatedBuildInputsFile="$3"
> +    local pkg="$1"; shift
> +    local var="$1"; shift

No, he `shift`s arguments to use `$@` later.
