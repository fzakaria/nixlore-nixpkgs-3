From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 17:22:52 +0000
Message-ID: <63863.rc308844546@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r308844546
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,181 @@
> [...]
> +      description = "Yggdrasil Network Service";
> +      path = [ cfg.package ] ++ optional (configProvided && configFileProvided) pkgs.jq;
> +      bindsTo = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        ${generateConfig} | yggdrasil -normaliseconf -useconf > /run/yggdrasil/yggdrasil.conf

```suggestion
        ${generateConfig} > $RUNTIME_DIRECTORY/yggdrasil.conf
```
`normaliseconf` is a no-op since yggdrasil populates the config with defaults when it reads it regardless, so a `preStart` really isn't necessary except in the case where you need to do the jq config merge (or genconf).

Is this + the use of /etc/ intended to help yggdrasilctl find the admin socket? It feels like there should be a more declarative way to do that, perhaps by wrapping yggdrasilctl via `makeWrapper`? Hm...
