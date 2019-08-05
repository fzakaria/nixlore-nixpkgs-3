From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: user, forwarding and local state dir
Date: Mon, 05 Aug 2019 03:20:01 +0000
Message-ID: <65878.rc310427578@nixpkgs.nixlore.dev>
In-Reply-To: <65878.patch.ab9a1142a46b@nixpkgs.nixlore.dev>
References: <65878@nixpkgs.nixlore.dev> <65878.patch.ab9a1142a46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65878#discussion_r310427578
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -211,6 +226,24 @@ in
>  
>      boot.kernelModules = [ "tun" ];
>  
> +    boot.kernel.sysctl = lib.mkIf cfg.enableForwarding ({
> +      "net.ipv4.ip_forward" = true;
> +    } // (if config.networking.enableIPv6 then {

optionalAttrs ?
