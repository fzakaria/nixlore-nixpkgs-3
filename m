From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 01:33:10 +0000
Message-ID: <84122.rc405207842@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405207842
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -30,72 +30,77 @@ rec {
> [...]
> -          { key = "qemu"; system.build.qemu = qemu; }
> -          { key = "nodes"; _module.args.nodes = nodes; }
> -        ] ++ optional minimal ../modules/testing/minimal-kernel.nix;
> -    };
> +      import ./eval-config.nix {
> +        inherit system;
> +        modules = configurations ++ extraConfigurations;
> +        baseModules = (import ../modules/module-list.nix) ++

Shouldn't be indented
