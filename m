From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Sat, 27 Mar 2021 00:59:46 +0000
Message-ID: <80113.rc602646533@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r602646533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
> @@ -0,0 +1,49 @@
> [...]
> +  config =
> +    let
> +      cfg = config.services.stevenBlackHosts;
> +    in mkIf cfg.enable {
> +
> +      services.stevenBlackHosts.flags={
> +        compress = mkDefault true;
> +        skipstatichosts = mkDefault true;

```suggestion
        skipStaticHosts = mkDefault true;
```
