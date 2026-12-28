From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Mon, 28 Dec 2026 07:51:21 +0000
Message-ID: <578642.rc5071559546@nixpkgs.nixlore.dev>
In-Reply-To: <578642.patch.e852ab0555c3@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev> <578642.patch.e852ab0555c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642#discussion_r5071559546
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228075121.tuNL18xScZvAtZWVx0j852RrZ_Li4iMcONUt-_SvYXU@z>

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -51,6 +51,10 @@ if [ -e @out@/nix-support/cc-cflags ]; then
>      NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/cc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
>  fi
> 
> +if [[ "$cInclude" = 1 ]] && [ -e @out@/nix-support/libc-cflags-before ]; then
> +    NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@="$(< @out@/nix-support/libc-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"

Should this be `libc-cflags-before`?
