From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pxe: init (WIP, do not merge)
Date: Sun, 29 Mar 2020 18:49:58 +0000
Message-ID: <83443.rc399837413@nixpkgs.nixlore.dev>
In-Reply-To: <83443.rc399836908@nixpkgs.nixlore.dev>
References: <83443@nixpkgs.nixlore.dev> <83443.rc399836908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83443#discussion_r399837413
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netboot.nix b/nixos/modules/services/networking/netboot.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  nixos = import (pkgs.path + "/nixos") {
> +    inherit configuration;
> +    # system = ...;
> +  };
> +in
> +  pkgs.symlinkJoin {

Also people want likely pass there own NixOS configuration to the netboot instance as well. You can have a look at `containers.<name>.config` in `nixpkgs/nixos/modules/virtualisation/containers.nix`
