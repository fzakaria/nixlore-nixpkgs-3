From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay module: init
Date: Mon, 02 Sep 2019 23:01:13 +0000
Message-ID: <67972.rc320053494@nixpkgs.nixlore.dev>
In-Reply-To: <67972.patch.a22659e0157a@nixpkgs.nixlore.dev>
References: <67972@nixpkgs.nixlore.dev> <67972.patch.a22659e0157a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67972#discussion_r320053494
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -0,0 +1,80 @@
> [...]
> +        type = types.str;
> +        default = "nobody";
> +        description = ''
> +          User to use when running Syncplay.
> +        '';
> +      };
> +
> +      group = mkOption {

Is there any point in making user and group configurable? You could also try to use `DynamicUser`
