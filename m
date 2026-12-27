From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 13:20:14 +0000
Message-ID: <594575.rc5066473384@nixpkgs.nixlore.dev>
In-Reply-To: <594575.rc5066257239@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.rc5066257239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066473384
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -690,6 +690,10 @@ in
>          serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
>        };
>  
> +      services."kmod-static-nodes" = lib.mkIf withKmod {
> +        serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
> +      };
> +

@Skyb0rg007 was doing this in a separate PR. I'd skip it here. This can also be nicely done outside of the staging cycle.
