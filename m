From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Sun, 08 Mar 2020 16:07:44 +0000
Message-ID: <74316.rc389383040@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r389383040
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -42,8 +42,127 @@ let
>      (assertValueOneOf "VirtualEthernet" boolValues)
>    ];
>  
> +  bindMounts = mkOption {
> +    type = with types; attrsOf (submodule {
> +      options = {
> +        source = mkOption {
> +          type = either str path;

The path will be copied to the Nix-Store and the store-path will be mounted when using `types.path` here. We either want to drop it completely or do something like `apply = toString` (`"${./.}"` is a store-path, `"${toString ./.}"` is the (unvalidated) string-representation of the path-value)
