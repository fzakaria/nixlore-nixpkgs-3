From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Sat, 19 Oct 2019 18:07:06 +0000
Message-ID: <68897.rc336747668@nixpkgs.nixlore.dev>
In-Reply-To: <68897.rc336746358@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.rc336746358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r336747668
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -218,16 +227,47 @@ if [ -z "$_NIXOS_REBUILD_REEXEC" ]; then
> [...]
> +# build from the flake.
> +if [[ -n $flake ]]; then
> +    if [[ $flake =~ ^(.*)\#([^\#\"]*)$ ]]; then
> +       flake="${BASH_REMATCH[1]}"
> +       flakeAttr="${BASH_REMATCH[2]}"
> +    fi
> +    if [[ -z $flakeAttr ]]; then
> +        hostname=$(cat /proc/sys/kernel/hostname)

doesn't hostname=$(</proc/sys/kernel/hostname) work too? Not sure what the benefits are of the 3 different ways to write this
