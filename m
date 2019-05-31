From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 23:45:03 +0000
Message-ID: <62153.rc289579718@nixpkgs.nixlore.dev>
In-Reply-To: <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289579718
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,242 @@ let
> [...]
> +      hinfo = mkOption {
> +        type = types.bool;
>          default = false;
>          description = ''
> -          Whether to enable the mDNS NSS (Name Service Switch) plug-in.
> -          Enabling it allows applications to resolve names in the `.local'
> -          domain by transparently querying the Avahi daemon.
> +          Whether to register an mDNS HINFO record which contains information about the

```suggestion
          Whether to register a mDNS HINFO record which contains information about the
```
