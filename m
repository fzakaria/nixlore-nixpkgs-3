From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: allow customizing the kernel RANDSTRUCT seed
Date: Sat, 12 Jan 2019 09:50:19 +0000
Message-ID: <53826.rc247308207@nixpkgs.nixlore.dev>
In-Reply-To: <53826.patch.8769d2d58cb3@nixpkgs.nixlore.dev>
References: <53826@nixpkgs.nixlore.dev> <53826.patch.8769d2d58cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53826#discussion_r247308207
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -67,6 +68,19 @@ in
>        description = "A list of additional patches to apply to the kernel.";
>      };
>  
> +    boot.kernel.randstructSeed = mkOption {
> +      type = types.str;

It'd be neat to be able to read the seed from a file instead (e.g., if I want to share my config but not the seed)
