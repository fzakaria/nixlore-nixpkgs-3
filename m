From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Wed, 26 Jul 2017 04:26:03 +0000
Message-ID: <24944.rc129479493@nixpkgs.nixlore.dev>
In-Reply-To: <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r129479493
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -131,6 +135,11 @@ filterExisting() {
>  wrapProgram() {
>      local prog="$1"
>      local hidden
> +
> +    # We should only be wrapping executable files.
> +    [[ -f "${prog}" && -x "${prog}" ]] || \
> +        die "wrapProgram cannot be invoked on ${prog} because it is not an executable file"
> +

I would personally prefer moving this into a function to avoid the duplication.
