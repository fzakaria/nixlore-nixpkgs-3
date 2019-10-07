From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Mon, 07 Oct 2019 00:27:24 +0000
Message-ID: <59999.rc331819074@nixpkgs.nixlore.dev>
In-Reply-To: <59999.rc279148928@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.rc279148928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r331819074
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/java/canonicalize-jar.sh b/pkgs/build-support/java/canonicalize-jar.sh
> @@ -0,0 +1,28 @@
> [...]
> +    # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +    find -- "$input-tmp" -exec touch -t 198001010000.00 {} +
> +    rm "$input"
> +    pushd "$input-tmp" 2>/dev/null
> +    # -q|--quiet, -r|--recurse-paths
> +    # -o|--latest-time: canonicalizes overall archive mtime
> +    # -X|--no-extra: don't store platform-specific extra file attribute fields
> +    @zip@ -qroX "$outer/tmp-out.jar" . 2> /dev/null

This won't work because then you'll record the input directory name. We need to be inside `$input-tmp`.
