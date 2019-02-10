From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Sun, 10 Feb 2019 07:17:05 +0000
Message-ID: <42838.rc255325976@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc255325802@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc255325802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r255325976
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
> @@ -0,0 +1,137 @@
> [...]
> +        to an intermediate string that can be parsed by generate-config.pl to
> +        answer the kernel `make defconfig`.
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = types.attrsOf kernelItem;
> +      example = literalExample '' with lib.kernel; {

The description hasn t been updated after lib.kernel got removed. The reason for removal was that i wanted to propose a more holistic version before committing to a public api. So right now structured configs are not practical to use unless you know the implementation (i.e., your solution). I 've started drafting a proposal but i got kinda busy. The idea being to solve https://github.com/NixOS/nixpkgs/issues/41103
