From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Sun, 02 Feb 2020 21:11:15 +0000
Message-ID: <77639.rc373875394@nixpkgs.nixlore.dev>
In-Reply-To: <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r373875394
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -120,6 +120,14 @@ let
> [...]
>          };
>        };
> +      registry = {
> +        enabled = cfg.registry.enable;
> +        host = cfg.registry.host;
> +        port = cfg.registry.port;
> +        key = cfg.registry.keyFile;
> +        api_url = "http://localhost:5000/";

Except for `cfg.registry.enable`, we should just direct users to use the `services.dockerRegistry.*` options, and read back from them when configuring gitlab.

This would allow users to customize the registry even further when needed, and we wouldn't have to duplicate defining configuration options here and in there.
