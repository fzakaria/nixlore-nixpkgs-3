From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Sat, 11 May 2019 21:46:30 +0000
Message-ID: <61321.rc283112460@nixpkgs.nixlore.dev>
In-Reply-To: <61321.patch.1b7b1dbe2f88@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev> <61321.patch.1b7b1dbe2f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#discussion_r283112460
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

I am not convinced this is the best way to solve this right now.

The issue was that we would add `onlink` routes for all network devices on the system. Introduced in https://github.com/systemd/systemd/commit/4912ab7774ccc1eed07bfbbc6b87e8a23b1f5495 systemd would set the `onlink` attribute for all routes that didn't come with static addresses.
