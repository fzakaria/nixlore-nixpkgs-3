From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Fri, 04 Aug 2017 17:00:23 +0000
Message-ID: <27879.rc131437082@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r131437082
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -1,28 +1,37 @@
>  # `-B@out@/bin' forces cc to use ld-wrapper.sh when calling ld.
>  export NIX_CFLAGS_COMPILE="-B@out@/bin/ $NIX_CFLAGS_COMPILE"
>  
> +# Export and assign separately in order that a failing $(..) will fail
> +# the script.

Added back better comment without typo.
