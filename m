From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] VM test closure checks
Date: Sat, 17 Dec 2022 00:06:47 +0000
Message-ID: <70981.rc1051251153@nixpkgs.nixlore.dev>
In-Reply-To: <70981.rc1042586310@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev> <70981.rc1042586310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981#discussion_r1051251153
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -36,9 +36,15 @@ rec {
> [...]
> +          { key = "vm";
> +            documentation.nixos.enable = false;
> +            system.build.qemu = qemu;
> +            _module.args.nodes = nodes;
> +            # Ensure that NixOS configurations don't have -dev paths
> +            # or gcc.out in their closures.
> +            system.forbiddenDependencies = mkDefault "(-dev$)|(-gcc-[0-9\.]+$)|(gcc-wrapper)";
> +            system.maxClosureSize = mkDefault (1024 * 1024 * 1024);

Sounds good, I think.
