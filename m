From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Fri, 15 Feb 2019 02:22:43 +0000
Message-ID: <50891.rc257085709@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc256813633@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc256813633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r257085709
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -32,23 +220,48 @@ with lib;
>    config = mkIf config.services.tinydns.enable {
>      environment.systemPackages = [ pkgs.djbdns ];
>  
> -    users.users.tinydns = {};
> +    users.users.tinydns = {

Ah, OK.
