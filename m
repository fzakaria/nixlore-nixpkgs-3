From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetworkManager nixos: add noDns option
Date: Tue, 08 May 2018 11:16:32 +0000
Message-ID: <39921.rc186693111@nixpkgs.nixlore.dev>
In-Reply-To: <39921.patch.6c4c36fcbc2f@nixpkgs.nixlore.dev>
References: <39921@nixpkgs.nixlore.dev> <39921.patch.6c4c36fcbc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39921#discussion_r186693111
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -205,14 +206,20 @@ in {
>          };
>        };
>  
> -      useDnsmasq = mkOption {
> -        type = types.bool;
> -        default = false;
> +      dns = mkOption {
> +        type = types.enum ["auto" "dnsmasq" "none"];

nitpick - can you add spaces inside the list ```[ "auto" "dnsmasq" "none" ]```
