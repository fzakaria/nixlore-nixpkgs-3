From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Fri, 17 May 2019 11:03:44 +0000
Message-ID: <61321.rc285078417@nixpkgs.nixlore.dev>
In-Reply-To: <61321.rc283112460@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev> <61321.rc283112460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#discussion_r285078417
X-GitHub-Login: andir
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

:+1: I created an issue for this (#61629) and also added it to our systemd project board https://github.com/NixOS/nixpkgs/projects/22. (I am trying to populate that more with all the things we come across wile working on this PR).
