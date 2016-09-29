From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add user target support
Date: Thu, 29 Sep 2016 07:18:57 +0000
Message-ID: <19069.rc81077330@nixpkgs.nixlore.dev>
In-Reply-To: <19069.patch.1049fd49ed3e@nixpkgs.nixlore.dev>
References: <19069@nixpkgs.nixlore.dev> <19069.patch.1049fd49ed3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19069#discussion_r81077330
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -630,6 +640,13 @@ in
>        description = "Definition of systemd per-user socket units.";
>      };
>  
> +    systemd.user.targets = mkOption {
> +      default = {};
> +      type = types.attrsOf types.optionSet;

`optionSet` is deprecated, please use `submodule` instead.

See #18511 for how systemd `optionSet`s options can be turned in `submodule`s.
