From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextdns: init at 1.7.0
Date: Tue, 05 May 2020 17:19:52 +0000
Message-ID: <84073.rc420277294@nixpkgs.nixlore.dev>
In-Reply-To: <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
References: <84073@nixpkgs.nixlore.dev> <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84073#discussion_r420277294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
> @@ -0,0 +1,41 @@
> [...]
> +  cfg = config.services.nextdns;
> +in {
> +  options = {
> +    services.nextdns = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether or not to enable the NextDNS DNS/53 to DoH Proxy service.";

```suggestion
        description = "Whether to enable the NextDNS DNS/53 to DoH Proxy service.";
```
