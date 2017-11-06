From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 13:34:20 +0000
Message-ID: <30882.rc149079123@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r149079123
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binutils-wrapper/ld-wrapper.sh b/pkgs/build-support/binutils-wrapper/ld-wrapper.sh
> @@ -115,7 +115,11 @@ then
> [...]
>                          libs["lib${p:2}.so"]=1
>                          ;;
> -                    "${NIX_STORE:-}"/*.so | "${NIX_STORE:-}"/*.so.*)
> +                    # Note that we used to only look at shared libraries in /nix/store.
> +                    # However, some packages (libssh2) build non-installed executables
> +                    # in their build trees which link against shared libraries
> +                    # in their tree. Linking these breaks if we are so restrictive.
> +                    */*.so | */*.so.*)

Same here, shouldn't this be a separate PR by its own on top of #29396 ?
