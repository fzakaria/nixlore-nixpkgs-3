From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: networking.services: Add vpnc module
Date: Fri, 17 Jan 2020 18:41:09 +0000
Message-ID: <77892.rc368079990@nixpkgs.nixlore.dev>
In-Reply-To: <77892.patch.428dcc80a61a@nixpkgs.nixlore.dev>
References: <77892@nixpkgs.nixlore.dev> <77892.patch.428dcc80a61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77892#discussion_r368079990
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpnc.nix b/nixos/modules/services/networking/vpnc.nix
> @@ -0,0 +1,97 @@
> [...]
> +  buildService = key: value: nameValuePair "vpnc-${key}" {
> +    description = "VPNC for ${key}";
> +    # No automatic startup, password
> +
> +    path = [ pkgs.iptables pkgs.nettools pkgs.iproute ];
> +    serviceConfig = {
> +      ExecStart = "${pkgs.vpnc}/bin/vpnc /etc/vpnc/${key}.conf";
> +      ExecStartPost = "${up}";

you can pass `up` directly, without doing the string interpolation,
