From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 20:11:59 +0000
Message-ID: <83888.rc401184881@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.d83e9c95738d@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.d83e9c95738d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401184881
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/audit-blas.sh b/pkgs/build-support/setup-hooks/audit-blas.sh
> @@ -0,0 +1,35 @@
> [...]
> +    [ -e "$dir" ] || return 0
> +
> +    local i
> +    while IFS= read -r -d $'\0' i; do
> +        if ! isELF "$i"; then continue; fi
> +
> +        if $OBJDUMP -p "$i" | grep 'NEEDED' | awk '{ print $2; }' | grep -q '\(libmkl_rt.so\|libopenblas.so.0\)'; then
> +            echo "Found direct BLAS/LAPACK implementation reference in $i. Depend on blas / lapack instead."

This error should be a bit more actionable. It should explain *why* you should depend on `blas` / `lapack` instead and how you can still use a specific implementation if you know what you're doing.
