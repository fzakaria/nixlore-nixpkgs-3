From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] VM test closure checks
Date: Sun, 27 Oct 2019 11:14:47 +0000
Message-ID: <70981.rc339337153@nixpkgs.nixlore.dev>
In-Reply-To: <70981.rc334248187@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev> <70981.rc334248187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981#discussion_r339337153
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -410,6 +410,27 @@ in
> [...]
> +        An extended regular expression that matches store paths that
> +        should not appear in the system closure.
> +      '';
> +    };
> +
> +    system.maxClosureSize = mkOption {
> +      default = null;
> +      example = "-dev$";

Indeed, thanks!
