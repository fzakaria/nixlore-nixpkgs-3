From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services: Add Interplanetary File System service - rebased
Date: Wed, 02 Nov 2016 20:18:10 +0000
Message-ID: <20087.rc86232979@nixpkgs.nixlore.dev>
In-Reply-To: <20087.patch.00b9a5441041@nixpkgs.nixlore.dev>
References: <20087@nixpkgs.nixlore.dev> <20087.patch.00b9a5441041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20087#discussion_r86232979
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.ipfs ];
> +
> +    users.extraUsers = optionalAttrs (cfg.user == "ipfs") singleton {
> +      name = "ipfs";

nit: Use `mkIf` instead of `optionalAttrs`.
nit: `singleton` will create a list element which is not extensible, use the user name instead, in which case the name would not be needed.

``` nix
{
  users.extraUsers = mkIf (cfg.user == "ipfs") {
    ipfs = {
       group = cfg.group;
       home = …;
       …;
    };
  };
}
```
