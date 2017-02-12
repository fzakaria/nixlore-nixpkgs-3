From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firewall: Add support for arbitrary rules for input, output and forward
Date: Sun, 12 Feb 2017 00:21:22 +0000
Message-ID: <12940.rc100680132@nixpkgs.nixlore.dev>
In-Reply-To: <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
References: <12940@nixpkgs.nixlore.dev> <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12940#discussion_r100680132
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -53,6 +65,16 @@ let
>        }
>      '';
>  
> +  getTargetForPolicy = policy:
> +    if policy == "ACCEPT"
> +    then "nixos-fw-accept"
> +    else "nixos-fw-refuse";

This seems a bit odd (without looking at the rest). If I hear policy I'd expect the following:

> Only built-in (non-user-defined) chains can have policies, and neither built-in nor user-defined chains can be policy targets.
