From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use C compiler from Nix
Date: Wed, 03 Jul 2019 15:56:16 +0000
Message-ID: <64252.rc300036168@nixpkgs.nixlore.dev>
In-Reply-To: <64252.rc300011193@nixpkgs.nixlore.dev>
References: <64252@nixpkgs.nixlore.dev> <64252.rc300011193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64252#discussion_r300036168
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/builder.sh b/pkgs/tools/system/plan9port/builder.sh
> @@ -3,10 +3,26 @@ source $stdenv/setup
> [...]
> +            shift 2
> +        else
> +            linkFlags+=( "$1" )
> +            shift
> +        fi
> +    done
> +    echo "${linkFlags[*]}"
> +}

plan9port wants to use the C compiler as a linker.  Apparently passing `-rpath` to the C compiler works fine for clang, but `-Wl,-rpath` is required for gcc, so this fails on NixOS with a million "bad ELF type" messages - presumably because it's trying to link the rpath directory as an object file?

If it attempted to use `ld` instead of `gcc` (which seems more sane), this would be fine.
