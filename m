From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 15:01:04 +0000
Message-ID: <86488.rc418968509@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc418946261@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc418946261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418968509
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,266 @@
> [...]
> +      default = true;
> +      description = ''
> +        Whether users of the `wheel` group must
> +        provide a password to run commands as super user via <command>doas</command>.
> +      '';
> +    };
> +
> +    configFile = mkOption {

The simplest answer is: the `sudo` module had both, and all I did was copy-paste the module and apply liberal changes to it. So, they'll interact the same way that `sudo`'s `extraConfig` and `configFile` do. That is to say: I don't really know how they interact, precisely; however, considering its presence in the `sudo` module, I assume there are no notable problems with this approach.

I think it would be nice to be mostly uniform with the `sudo` module so it's *almost* a drop-in replacement, but I don't have strong feelings about it. Feel free to sway me :)
