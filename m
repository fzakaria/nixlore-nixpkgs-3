From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Wed, 26 Jul 2017 04:25:30 +0000
Message-ID: <24944.rc129479438@nixpkgs.nixlore.dev>
In-Reply-To: <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r129479438
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -24,6 +24,10 @@ makeWrapper() {
>      local params varName value command separator n fileNames
>      local argv0 flagsBefore flags
>  
> +    # We should only be wrapping executable files.
> +    [[ -f "${original}" && -x "${original}" ]] || \
> +        die "makeWrapper cannot be invoked on ${prog} because it is not an executable file"

Shouldn't that be ```${original}``` instead of ```${prog}``` ?
