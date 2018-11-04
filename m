From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Sun, 04 Nov 2018 11:29:53 +0000
Message-ID: <49734.rc230584958@nixpkgs.nixlore.dev>
In-Reply-To: <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r230584958
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -0,0 +1,103 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        If enabled, run dockd as a systemd user service.
> +      '';
> +    };
> +
> +    dockedConfPath = mkOption {

I appreciate the effort you took to make this configurable, but I don't think it's necessary to maintain this solution. Most services simply define [a configuration in etc](https://nixos.org/nixos/options.html#environment.etc).

Of course your solution is more powerful, because it allows the possibility to have a mutable config file, but is that worth the overhead of a different solution?

I may well be wrong, because I don't know anything about operating `dockd`.
