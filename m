From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sat, 08 Dec 2018 20:05:29 +0000
Message-ID: <51109.rc240014966@nixpkgs.nixlore.dev>
In-Reply-To: <51109.rc240013824@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev> <51109.rc240013824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#discussion_r240014966
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -1,4 +1,13 @@
> [...]
> +    prefix == "nixos-lib" ||
> +    (prefix == "" && builtins.pathExists "${path}/nixos-lib");
> +in
> +
>  { configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>
> +, lib ? if builtins.any looks-like-nixos-lib builtins.nixPath
> +          then import <nixos-lib>
> +          else import ../lib

Rather than setting lib like this, I think they would prefer to use the modular way (as mentioned in various comments), setting `_module.args.lib`. This requires some changes to `lib/modules.nix` to not make lib a special case any more, but I think this would be more in line with what we already have for e.g. pkgs.
