From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Sat, 08 Oct 2022 11:43:45 +0000
Message-ID: <82131.rc990631612@nixpkgs.nixlore.dev>
In-Reply-To: <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r990631612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/xargs-j.sh b/pkgs/os-specific/bsd/xargs-j.sh
> @@ -0,0 +1,17 @@
> [...]
> +declare -a args=()
> +
> +token=$1
> +shift
> +
> +while (( $# )); do
> +    if [[ "$1" = "$token" ]]; then
> +		mapfile -t -O $(("${#args[@]}" + 1)) args

You are mixing tabs and spaces here
