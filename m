From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsswitch: Make databases more configurable
Date: Sun, 26 Apr 2020 01:17:59 +0000
Message-ID: <85998.rc415183372@nixpkgs.nixlore.dev>
In-Reply-To: <85998.rc415159668@nixpkgs.nixlore.dev>
References: <85998@nixpkgs.nixlore.dev> <85998.rc415159668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85998#discussion_r415183372
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -10,35 +10,44 @@ let
> [...]
> -    ++ optional sssd "sss"
> -    ++ optional ldap "ldap";
> -
> -  servicesArray = [ "files" ]
> -    ++ optional sssd "sss";
> +  hostArray = mkMerge [
> +    (mkBefore [ "files" ])
> +    (optional mymachines "mymachines")

Thanks, should be fixed
