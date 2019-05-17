From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Fri, 17 May 2019 10:11:33 +0000
Message-ID: <61321.rc285063279@nixpkgs.nixlore.dev>
In-Reply-To: <61321.rc283112460@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev> <61321.rc283112460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#discussion_r285063279
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -59,7 +59,14 @@ in
>            in {
>              DHCP = override (dhcpStr cfg.useDHCP);
>            } // optionalAttrs (gateway != [ ]) {
> -            gateway = override gateway;
> +            routes = override [

It's certainly not ideal but then again adding the default gateway to every interface is FUBAR anyway. This fix is IMHO fine until we finally deprecate `networking.defaultGateway` and move it to the per interface configurations.
