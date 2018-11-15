From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: restart changed socket units
Date: Thu, 15 Nov 2018 11:25:49 +0000
Message-ID: <50340.rc233805681@nixpkgs.nixlore.dev>
In-Reply-To: <50340.patch.c282114bc48e@nixpkgs.nixlore.dev>
References: <50340@nixpkgs.nixlore.dev> <50340.patch.c282114bc48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50340#discussion_r233805681
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
> @@ -20,28 +20,44 @@ in {
> [...]
> +        default = "root";
> +        description = "Group of the socket if it is defined as a Unix socket.";
> +      };
> +
> +      socketMode = mkOption {
> +        type = types.str;
> +        default = "0660";
> +        description = "File mode of the socket if it is defined as a Unix socket.";

I suggest we don't bikeshed this PR on this discussion, but…

Would it maybe make sense to make a `socket` type which contains all these options, since it may well be used in multiple places? It doesn't seem that nice to have these settings which are essentially aliases for `systemd.sockets.fcgiwrap.socketConfig.*`.
