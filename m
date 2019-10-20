From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Sun, 20 Oct 2019 23:27:22 +0000
Message-ID: <71052.rc336804449@nixpkgs.nixlore.dev>
In-Reply-To: <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r336804449
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,72 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    config = mkIf cfg.enable {
> +      environment.systemPackages = with pkgs; [ imwheel ];
> +
> +      nixpkgs.overlays = singleton (self: super: {

Why is this needed? Why does it read the rcfile from within its nix store path and not `/etc/X11/imwheel/imwheelrc`?
I see there's a patch here
```
substituteInPlace Makefile.in --replace "ETCDIR = " "ETCDIR = $out"
substituteInPlace util.c --replace "/etc/X11/imwheel" "$out/etc/X11/imwheel"
```

Which works on `util.c`, we should probably remove this and perhaps use `installFlags` to make it install the file to the nix store.
