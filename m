From: "9glenda" <9glenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Thu, 27 Oct 2022 19:39:01 +0000
Message-ID: <82131.rc1007296877@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc1007294360@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc1007294360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r1007296877
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
> @@ -0,0 +1,900 @@
> [...]
> +    set -eu
> +
> +    args=()
> +    declare -i path_args=0
> +
> +    while (( $# )); do
> +      if (( $# == 1 )); then
> +        if (( $path_args > 1)) || [[ "$1" = */ ]]; then

If this is supposed to be a posix shell script (I assume it's bash) it is not posix compliant
