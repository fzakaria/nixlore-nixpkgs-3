From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plan9port: fix linker flags for macosx
Date: Thu, 20 Feb 2020 23:56:56 +0000
Message-ID: <80603.rc382326595@nixpkgs.nixlore.dev>
In-Reply-To: <80603.rc382269850@nixpkgs.nixlore.dev>
References: <80603@nixpkgs.nixlore.dev> <80603.rc382269850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80603#discussion_r382326595
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/builder.sh b/pkgs/tools/system/plan9port/builder.sh
> @@ -8,13 +8,20 @@ plan9portLinkFlags()
> [...]
> -        else
> +            ;;
> +        -no_uuid)
> +            linkFlags+=( "-Wl,$1" )
> +            shift
> +            ;;
> +        *)
>              linkFlags+=( "$1" )

That works and makes it simpler.
