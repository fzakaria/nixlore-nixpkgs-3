From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Thu, 17 May 2018 10:41:05 +0000
Message-ID: <39142.rc188913878@nixpkgs.nixlore.dev>
In-Reply-To: <39142.rc188910042@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev> <39142.rc188910042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#discussion_r188913878
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -229,15 +229,19 @@ in {
> [...]
>              };
>  
>              type = mkOption {
>                type = types.enum (attrNames dispatcherTypesSubdirMap);
>                default = "basic";
>                description = ''
> -                Dispatcher hook type. Only basic hooks are currently available.
> +                Dispatcher hook type. Look up the hooks described at

I got confused at first too, my first tackle at the PR added:
 ```
dispatcherTypesSubdirMap = {
    "basic" = "";
    "pre-up" = "pre-up.d/";
    "up" = "";
    "pre-down" = "pre-down.d/";
    "down" = "";
    "vpn-pre-up" = "pre-up.d/";
    "vpn-up" = "";
    "vpn-pre-down" = "pre-down.d/";
    "vpn-down" = "";
    "hostname" = "";
    "dhcp4-change" = "";
    "dhcp6-change" = "";
    "connectivity-change" = "";
  };```
but then as I got to deploy my script realized that the addition might be misleading since the scripts end up in the same folder and they must check themselves their second parameter value ( e.g., if `[ "$2"= "dhcp4-change"] then .... fi` to act only for dchp4 events) so I reverted the change
