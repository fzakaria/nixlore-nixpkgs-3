From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 15:13:41 +0000
Message-ID: <27536.rc130636607@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130635158@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130635158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130636607
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash b/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash
> @@ -0,0 +1,103 @@
> [...]
> +                ;;
> +            -L)
> +                echo "cctools LD does not support '-L foo' or '-l foo'" >&2
> +                exit 1
> +                ;;
> +            -l)
> +                echo "cctools LD does not support '-L foo' or '-l foo'" >&2
> +                exit 1

Note that this isn't a failure to parse `-Lpath` or `-llib`, just `-L path` and `-l lib`. The latter is supported by the GNU toolchain nowadays but can't be expected to work everywhere (and, FWIW, from my understanding this is a limitation of the real linker program, not this script)
