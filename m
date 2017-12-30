From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 03:51:29 +0000
Message-ID: <26805.rc159116281@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.a1cdc2011ed0@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.a1cdc2011ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116281
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -3,24 +3,45 @@
>  fixupOutputHooks+=(_doStrip)
>  
>  _doStrip() {
> -    if [ -z "$dontStrip" ]; then
> +    # We don't bother to strip build platform code because it shouldn't make it
> +    # to $out anyways---if it does, that's a bigger problem that a lack of
> +    # stripping will help catch.
> +    local -ra flags=(dontStripHost dontStripTarget)

Are these supposed to be used by the user? If so, are they documented anywhere?
