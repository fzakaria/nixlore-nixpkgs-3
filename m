From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Wed, 05 Oct 2016 18:05:28 +0000
Message-ID: <17933.rc82034041@nixpkgs.nixlore.dev>
In-Reply-To: <17933.patch.e234f736cbc8@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev> <17933.patch.e234f736cbc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#discussion_r82034041
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -0,0 +1,237 @@
> [...]
> +        type = types.lines;
> +        description = ''A set of commands called at the start of the interface
> +        setup.'';
> +      };
> +
> +      postSetup = mkOption {
> +        example = literalExample ''
> +          printf 'nameserver 10.200.100.1' | ${pkgs.openresolv}/bin/resolvconf -a wg0 -m 0

this example will not work, because it is not executed within in a shell - take a look at my version.
