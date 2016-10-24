From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap service: fix multiple simultaneous archives with a single key
Date: Mon, 24 Oct 2016 10:06:22 +0000
Message-ID: <19089.rc84656087@nixpkgs.nixlore.dev>
In-Reply-To: <19089.rc84651497@nixpkgs.nixlore.dev>
References: <19089@nixpkgs.nixlore.dev> <19089.rc84651497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19089#discussion_r84656087
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
> @@ -262,72 +256,82 @@ in
> [...]
> +          PermissionsStartOnly = "true";
> +        };
> +      }) gcfg.archives;
> 
>      # Note: the timer must be Persistent=true, so that systemd will start it even
>      # if e.g. your laptop was asleep while the latest interval occurred.
> -    systemd.timers = mapAttrs' (name: cfg: nameValuePair "tarsnap@${name}"
> +    systemd.timers = mapAttrs' (name: cfg: nameValuePair "tarsnap-${name}"

Per https://github.com/NixOS/nixpkgs/pull/19089#issuecomment-250622061 we now define distinct services rather than rely on systemd instantiation; the timers correspond to service units so they need to be changed, too.
