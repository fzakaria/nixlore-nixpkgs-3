From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon.nix: Add option nix.registry
Date: Sun, 01 Aug 2021 20:18:10 +0000
Message-ID: <84125.rc680560708@nixpkgs.nixlore.dev>
In-Reply-To: <84125.patch.74e7ef35fee7@nixpkgs.nixlore.dev>
References: <84125@nixpkgs.nixlore.dev> <84125.patch.74e7ef35fee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84125#discussion_r680560708
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -376,6 +376,59 @@ in
> [...]
> +                description = "The flake reference to which <option>from></option> is to be rewritten.";
> +              };
> +              flake = mkOption {
> +                type = types.unspecified;
> +                default = null;
> +                example = literalExample "nixpkgs";
> +                description = ''
> +                  The flake input to which <option>from></option> is to be rewritten.

It's not clear to me what "a flake input" means here. Input seems to be a role, rather than an intrinsic description of what it is that you need here. I guess you could equally say "a flake output attrset", because that's what defines an invoked flake. It'd also be helpful to know by which means this configuration is stored.
What happens when you use this option in a flake where you use `inputs.<input>.follows`? I don't think that important context preserved, is it?
