From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Sat, 01 Jun 2019 13:06:04 +0000
Message-ID: <62153.rc289604179@nixpkgs.nixlore.dev>
In-Reply-To: <62153.rc289580022@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.rc289580022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289604179
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,242 @@ let
> [...]
> 
> -      extraConfig = mkOption {
> -        default = "";
> -        type = types.lines;
> -        description = ''
> -          Extra config to append to avahi-daemon.conf.
> -        '';
> +      domain = mkOption {

Sounds like a good idea to me, though these option names come from avahi and I think it would therefore be better to keep them.
Regarding the ambiguity, I think this is not much of a problem, because the two options are on different levels.
