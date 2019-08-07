From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Wed, 07 Aug 2019 21:48:11 +0000
Message-ID: <66161.rc311777759@nixpkgs.nixlore.dev>
In-Reply-To: <66161.patch.b549b1400187@nixpkgs.nixlore.dev>
References: <66161@nixpkgs.nixlore.dev> <66161.patch.b549b1400187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161#discussion_r311777759
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -802,14 +802,17 @@ dumpVars() {
>  # Utility function: echo the base name of the given path, with the
>  # prefix `HASH-' removed, if present.
>  stripHash() {
> -    local strippedName
> +    local strippedName casematchOpt=0

I think you can use ```oldOpts=$(shopt -p nocasematch)``` to match how runHook works above.
