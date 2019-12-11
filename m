From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel/modules-closure.sh v2: fix the modules closure
Date: Wed, 11 Dec 2019 15:29:42 +0000
Message-ID: <69511.rc356664529@nixpkgs.nixlore.dev>
In-Reply-To: <69511.patch.1eed31584ecd@nixpkgs.nixlore.dev>
References: <69511@nixpkgs.nixlore.dev> <69511.patch.1eed31584ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69511#discussion_r356664529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -22,10 +22,13 @@ echo "kernel version is $version"
> [...]
> -    deps=$(modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module" \
> -        | sed 's/^insmod //') \
> -        || if test -z "$allowMissing"; then exit 1; fi
> +    # Obtain the module dependencies with modprobe.
> +    rawdeps=$(modprobe --config no-config -d "$kernel" --set-version "$version" --show-depends "$module") \
> +     || if test -z "$allowMissing"; then exit 1; fi
> +
>      if [[ "$deps" != builtin* ]]; then

`$deps` seems to be used before it being declared now
