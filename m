From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 15:08:29 +0000
Message-ID: <27536.rc130635158@nixpkgs.nixlore.dev>
In-Reply-To: <27536.patch.cd6c452ade3a@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.patch.cd6c452ade3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130635158
X-GitHub-Login: orivej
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

How can a general purpose linker just fail to process these args? This is bound to break linking something.
