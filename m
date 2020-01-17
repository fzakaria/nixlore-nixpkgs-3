From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: networking.services: Add vpnc module
Date: Fri, 17 Jan 2020 18:41:37 +0000
Message-ID: <77892.rc368080168@nixpkgs.nixlore.dev>
In-Reply-To: <77892.patch.428dcc80a61a@nixpkgs.nixlore.dev>
References: <77892@nixpkgs.nixlore.dev> <77892.patch.428dcc80a61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77892#discussion_r368080168
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpnc.nix b/nixos/modules/services/networking/vpnc.nix
> @@ -0,0 +1,97 @@
> [...]
> +        default = "linux";
> +        type = types.separatedString "";
> +        description = "Your group name";
> +      };
> +      secret = mkOption {
> +        default = "";
> +        type = types.separatedString "";
> +        description = "Your shared secret";

This shouldn't be part of the nix store, but instead a path where things are read from at runtime.

Maybe it's better to do that for the whole config file - I assume ipsec supports a lot of more options as well…
