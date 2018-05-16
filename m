From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: run api service and make socket activatable
Date: Wed, 16 May 2018 01:08:43 +0000
Message-ID: <40534.rc188479147@nixpkgs.nixlore.dev>
In-Reply-To: <40534.rc188211646@nixpkgs.nixlore.dev>
References: <40534@nixpkgs.nixlore.dev> <40534.rc188211646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40534#discussion_r188479147
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rkt.nix b/nixos/modules/virtualisation/rkt.nix
> @@ -39,26 +47,97 @@ in
> [...]
> +          SocketUser = "root";
> +          SocketGroup = "root";
> +          RemoveOnStop = true;
> +        };
>        };
>      };
>  
> +    systemd.tmpfiles.rules = [

I should have been clearer - sorry. In order to be able to actually interact with rkt without being root/using sudo, you need to be a member of the ```rkt``` group.

Without this PR:
```
peter@dolores:~ $ rkt list
list: failed to get pod handles: mkdir /var/lib/rkt/pods: permission denied
```

With it:
```
peter@dolores:~ $ rkt list
UUID	APP	IMAGE NAME	STATE	CREATED	STARTED	NETWORKS
```
