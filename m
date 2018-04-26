From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Thu, 26 Apr 2018 09:36:26 +0000
Message-ID: <34265.rc184327870@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#discussion_r184327870
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +      serviceConfig = {
> +        User = "nobody";
> +        Group = "nogroup";
> +        ExecStart = "${cfg.package}/bin/epmd -systemd";
> +        Type = "notify";
> +        StandardOutput = "journal";
> +        StandardError = "journal";

```journal``` is default anyway, so you don't have to set those.
