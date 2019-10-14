From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support sudo + --target-host
Date: Mon, 14 Oct 2019 21:39:01 +0000
Message-ID: <71143.rc334673567@nixpkgs.nixlore.dev>
In-Reply-To: <71143.patch.c7a252ccb153@nixpkgs.nixlore.dev>
References: <71143@nixpkgs.nixlore.dev> <71143.patch.c7a252ccb153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71143#discussion_r334673567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -111,17 +115,17 @@ buildHostCmd() {
>      if [ -z "$buildHost" ]; then
>          "$@"
>      elif [ -n "$remoteNix" ]; then
> -        ssh $SSHOPTS "$buildHost" env PATH="$remoteNix:$PATH" "$@"
> +        ssh $SSHOPTS "$buildHost" env PATH="$remoteNix:$PATH" "$maybeSudo$@"

Security policies might prevent `sudo` from passing `PATH`, so maybe something like @edolstra [suggested](https://github.com/NixOS/nixpkgs/pull/70734#issuecomment-541027201) might be needed after all.
