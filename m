From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Mon, 19 Nov 2018 20:23:13 +0000
Message-ID: <49734.rc234768843@nixpkgs.nixlore.dev>
In-Reply-To: <49734.rc234599698@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.rc234599698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r234768843
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -29,65 +31,131 @@ in
> [...]
> +        # set to null, specified that the user is not interested on doing nothing
> +        # with the hooks
> +        let
> +          dockHook = if cfg.dockHook == null then "exit 0" else cfg.dockHook;
> +          undockHook = if cfg.undockHook == null then "exit 0" else cfg.undockHook;
> +          inherit(pkgs) writeScript;
> +        in
> +        pkgs.dockd.override {

The problem is that the _real fix_ needs to be addressed in the upstream project. The path to the executable is hard-coded in the cpp source code https://github.com/libthinkpad/dockd/blob/master/hooks.cpp. And _the hack_ that this package does is to patch the source code to replace the hard-coded path to the one specified in the dockd package. The "improvement" is that if you want, you can have a script also in the nix store or in any other place in the system not just `/etc/dockd/{dock,undock}.hook`.
