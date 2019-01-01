From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Tue, 01 Jan 2019 16:51:33 +0000
Message-ID: <51894.rc244642483@nixpkgs.nixlore.dev>
In-Reply-To: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev> <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#discussion_r244642483
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/eval-modules.nix b/lib/eval-modules.nix
> @@ -0,0 +1,59 @@
> [...]
> +        { _module.args.pkgs = lib.mkIf (pkgs != null) (lib.mkForce pkgs); }
> +      ];
> +    };
> +
> +  in lib.evalModules' {
> +    inherit prefix;
> +    modules = modules ++ [ evalModule ];
> +    specialArgs = { modulesPath = toString ../nixos/modules; } // specialArgs // { inherit lib; };

The `modulesPath` is NixOS-specific. This might be undesirable if others projects (e.g. home-manager) want to use nixpkgs' module system.
