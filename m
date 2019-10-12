From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] VM test closure checks
Date: Sat, 12 Oct 2019 18:16:01 +0000
Message-ID: <70981.rc334248187@nixpkgs.nixlore.dev>
In-Reply-To: <70981.patch.84f7e76e8eed@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev> <70981.patch.84f7e76e8eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981#discussion_r334248187
X-GitHub-Login: Ma27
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

Shouldn't this give an example for the closure size?
