From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/networkd: update configuration options
Date: Mon, 09 Mar 2020 00:09:06 +0000
Message-ID: <82026.rc389421422@nixpkgs.nixlore.dev>
In-Reply-To: <82026.patch.00215e5bc0f0@nixpkgs.nixlore.dev>
References: <82026@nixpkgs.nixlore.dev> <82026.patch.00215e5bc0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82026#discussion_r389421422
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -641,13 +640,13 @@ let
>        '';
>      };
>  
> -    dhcpConfig = mkOption {
> +    dhcpV4Config = mkOption {

We probably still want to add a `mkRemovedOptionModule`, and print a short summary of what's in the release notes instead of just dropping the configuration options here.
