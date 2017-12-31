From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 02:21:05 +0000
Message-ID: <26805.rc159132578@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116281@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132578
X-GitHub-Login: Ericson2314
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

Added next to `dontStrip`'s.
