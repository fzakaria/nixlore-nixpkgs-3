From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kresd: Unified listen declarations
Date: Tue, 17 Dec 2019 01:55:36 +0000
Message-ID: <75803.rc358562596@nixpkgs.nixlore.dev>
In-Reply-To: <75803.patch.f886a14dbdba@nixpkgs.nixlore.dev>
References: <75803@nixpkgs.nixlore.dev> <75803.patch.f886a14dbdba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75803#discussion_r358562596
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -39,11 +50,12 @@ in
> [...]
> -    interfaces = mkOption {
> +    listenPlain = mkOption {
>        type = with types; listOf str;
> -      default = [ "::1" "127.0.0.1" ];
> +      default = [ "[::1]:53" "127.0.0.1:53" ];
>        description = ''
> -        What addresses the server should listen on. (UDP+TCP 53)
> +        What addresses the server should listen on.

I think it wouldn't hurt mentioning that it also expects a port. Maybe even mentioning that in a changelog entry might be useful to some users.
