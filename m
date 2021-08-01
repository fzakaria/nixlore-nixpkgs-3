From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon.nix: Add option nix.registry
Date: Sun, 01 Aug 2021 20:15:40 +0000
Message-ID: <84125.rc680560395@nixpkgs.nixlore.dev>
In-Reply-To: <84125.patch.74e7ef35fee7@nixpkgs.nixlore.dev>
References: <84125@nixpkgs.nixlore.dev> <84125.patch.74e7ef35fee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84125#discussion_r680560395
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -376,6 +376,59 @@ in
> [...]
> +                type = inputAttrs;
> +                example = { type = "indirect"; id = "nixpkgs"; };
> +                description = "The flake reference to be rewritten.";
> +              };
> +              to = mkOption {
> +                type = inputAttrs;
> +                example = { type = "github"; owner = "my-org"; repo = "my-nixpkgs"; };
> +                description = "The flake reference to which <option>from></option> is to be rewritten.";

`from>` can't be right.
