From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: elevate privileges when necessary
Date: Mon, 11 Mar 2019 04:52:25 +0000
Message-ID: <57333.rc264091383@nixpkgs.nixlore.dev>
In-Reply-To: <57333.patch.a8db0437d0e1@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev> <57333.patch.a8db0437d0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333#discussion_r264091383
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -4,6 +4,11 @@ if [ -x "@shell@" ]; then export SHELL="@shell@"; fi;
>  
>  set -e
>  
> +if [[ $EUID > 0 ]]; then
> +  echo -e "\033[31;1merror:\033[0m Permission denied. Try running nixos-rebuild as root." >&2
> +  exit 1
> +fi

`nixos-rebuild build` does not require root privileges. There are also other commands that do not require root privileges, so this must be applied only conditionally.
