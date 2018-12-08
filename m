From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sat, 08 Dec 2018 20:40:10 +0000
Message-ID: <51109.rc240015950@nixpkgs.nixlore.dev>
In-Reply-To: <51109.rc240013824@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev> <51109.rc240013824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#discussion_r240015950
X-GitHub-Login: 4z3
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

I wasn't aware `nixpkgs/lib` can be overridden :heart:
