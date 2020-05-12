From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres: Do not log timestamp
Date: Tue, 12 May 2020 22:56:24 +0000
Message-ID: <87219.rc424079977@nixpkgs.nixlore.dev>
In-Reply-To: <87219.rc422709125@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev> <87219.rc422709125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219#discussion_r424079977
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -192,6 +193,17 @@ in
>          '';
>        };
>  
> +      logLinePrefix = mkOption {
> +        type = types.str;
> +        default = "[%p] ";

I don’t know about that. [The code](https://github.com/systemd/systemd/blob/7d85383edbab73274dc81cc888d884bb01070bc2/src/shared/logs-show.c#L477) that prints it has been there since, at least, 2012. And if you google “journalctl” and go to images, you’ll see that they all contain the pid.
