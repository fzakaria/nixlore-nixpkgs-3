From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 19:43:06 +0000
Message-ID: <27879.rc130976517@nixpkgs.nixlore.dev>
In-Reply-To: <27879.rc130963089@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.rc130963089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130976517
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -1,28 +1,37 @@
>  # `-B@out@/bin' forces cc to use ld-wrapper.sh when calling ld.
>  export NIX_CFLAGS_COMPILE="-B@out@/bin/ $NIX_CFLAGS_COMPILE"
>  
> +# One line export + assign means missing files will not fail script. Not sure
> +# whether thsi is intentional.

Wait, we already check for file existence, so this is definitely isn't needed.
