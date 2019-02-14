From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Thu, 14 Feb 2019 12:56:09 +0000
Message-ID: <50891.rc256820541@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc256813633@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc256813633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r256820541
X-GitHub-Login: spacefrogg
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

It would not be necessary in this PR, but I have an extension in the pipeline (which only makes sense to introduce after this change has been approved) that would make use of a named user for sending authenticated DNS database updates to sub-ordinate tinydns instances.
