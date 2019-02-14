From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Thu, 14 Feb 2019 12:34:29 +0000
Message-ID: <50891.rc256813633@nixpkgs.nixlore.dev>
In-Reply-To: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r256813633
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

Is tinydns generating runtime data which a normal system user needs to access? I've never used this software, but from simply looking at this change it appears as if you could use a DynamicUser instead of creating a new static user with static ids.

See: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-254711838 and https://github.com/NixOS/nixpkgs/issues/20186#issue-187497088
