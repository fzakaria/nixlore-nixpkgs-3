From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 07:10:35 +0000
Message-ID: <60406.rc279253748@nixpkgs.nixlore.dev>
In-Reply-To: <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279253748
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -219,18 +219,18 @@ in {
> [...]
>      assertions =
>        [ { assertion =
> -            ((isNull cfg.listenAddress)
> -             || (isNull cfg.listenInterface)
> -            ) && !((isNull cfg.listenAddress)
> -                   && (isNull cfg.listenInterface)
> +            ((cfg.listenAddress == null)
> +             || (cfg.listenInterface == null)

```suggestion
             || cfg.listenInterface == null
```
