From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support sudo + --target-host
Date: Tue, 15 Oct 2019 05:58:38 +0000
Message-ID: <71143.rc334763317@nixpkgs.nixlore.dev>
In-Reply-To: <71143.rc334673567@nixpkgs.nixlore.dev>
References: <71143@nixpkgs.nixlore.dev> <71143.rc334673567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71143#discussion_r334763317
X-GitHub-Login: bjornfor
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

Good point. At least this works well with NixOS, I tested with my setup:

```
  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };
```

(I don't want to do change how PATH is handled here, as I feel it's orthogonal to this PR.)
