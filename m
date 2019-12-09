From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mame: 0.215 -> 0.216
Date: Mon, 09 Dec 2019 06:39:35 +0000
Message-ID: <74722.rc355282993@nixpkgs.nixlore.dev>
In-Reply-To: <74722.rc355280643@nixpkgs.nixlore.dev>
References: <74722@nixpkgs.nixlore.dev> <74722.rc355280643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74722#discussion_r355282993
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mame.nix b/nixos/modules/services/misc/mame.nix
> @@ -0,0 +1,51 @@
> [...]
> +        description = "IP address you use inside the virtual machine";
> +      };
> +      hostAddr = mkOption {
> +        type = types.str;
> +        description = "IP address of host network interface";
> +      };
> +    };
> +  };

@Lassulus Its a service for mame package (mame is an emulator of old machines). It creates a virtual network device which mame then uses. Without a service network under mame will not work.
