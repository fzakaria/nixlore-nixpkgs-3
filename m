From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Fri, 06 Mar 2020 11:22:04 +0000
Message-ID: <80865.rc388849863@nixpkgs.nixlore.dev>
In-Reply-To: <80865.rc382974199@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.rc382974199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r388849863
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,160 @@
> [...]
> +        type = types.str;
> +      };
> +    };
> +  };
> +  themeType = types.submodule {
> +    options = {
> +      package = mkOption {
> +        internal = true;

Doesn't need to be internal because of this though. Also why is `nullOr` necessary?
