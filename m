From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] systemd.network: module fixes
Date: Wed, 16 May 2018 06:42:08 +0000
Message-ID: <40573.rc188516491@nixpkgs.nixlore.dev>
In-Reply-To: <40573.patch.69c091096769@nixpkgs.nixlore.dev>
References: <40573@nixpkgs.nixlore.dev> <40573.patch.69c091096769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40573#discussion_r188516491
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -484,6 +484,16 @@ let
>        '';
>      };
>  
> +    vrf = mkOption {

Did you even test this?

Last time I checked after implementing this in networkd you also had to have a matching `.netdev` file with `Kind=vrf`. Currently we are not allowing `Kind=vrf`. See https://github.com/flokli/nixpkgs/blob/69c091096769ca2ce001beb1072ff0a25812be4e/nixos/modules/system/boot/networkd.nix#L33
