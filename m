From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Mon, 21 Oct 2019 13:04:21 +0000
Message-ID: <68897.rc337004581@nixpkgs.nixlore.dev>
In-Reply-To: <68897.rc336746358@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.rc336746358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r337004581
X-GitHub-Login: Mic92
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

```
read -r hostname < /proc/sys/kernel/hostname
```
is the fastest option since it does not require a subshell and hence forking. See also https://matthewbauer.us/blog/avoid-subshells.html
