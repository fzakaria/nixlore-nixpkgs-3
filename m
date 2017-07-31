From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Mon, 31 Jul 2017 21:07:44 +0000
Message-ID: <27536.rc130462344@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130461919@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130461919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130462344
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash b/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash
> @@ -0,0 +1,103 @@
> [...]
> +    symbolBloatObject=$outputNameLibless-symbol-hack.o
> +    if [[ ! -e $symbolBloatObject ]]; then
> +        printf '.private_extern _______child_hack_foo\nchild_hack_foo:\n' \
> +            | @binPrefix@as -- -o $symbolBloatObject
> +    fi
> +
> +    # first half of libs
> +    @binPrefix@ld -macosx_version_min 10.10 -arch x86_64 -dylib \

you can use `$MACOSX_DEPLOYMENT_TARGET`, that's defined in the stdenv.
