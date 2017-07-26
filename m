From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 22:44:16 +0000
Message-ID: <27657.rc129714979@nixpkgs.nixlore.dev>
In-Reply-To: <27657.patch.4964b104b946@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.patch.4964b104b946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r129714979
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -84,49 +85,60 @@ if [ "$NIX_DONT_SET_RPATH" != 1 ]; then
> [...]
> +                ;;
> +            -dynamic-linker)
> +                # Ignore the dynamic linker argument, or it
> +                # will get into the next clause. We don't want
> +                # to add the dynamic linker path to rpath.
> +                n=$((n + 1))
> +                ;;
> +            [^-]*.so | [^-]*.so.*)

Would `?` in `[^-]*.so | [^-]*.so.?` replicate the original regex more accurately?
