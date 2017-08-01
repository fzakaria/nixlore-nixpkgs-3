From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 06:01:25 +0000
Message-ID: <27536.rc130525168@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130461919@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130461919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130525168
X-GitHub-Login: Ericson2314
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

Thanks!
