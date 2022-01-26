From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Wed, 26 Jan 2022 13:48:56 +0000
Message-ID: <88093.rc792654668@nixpkgs.nixlore.dev>
In-Reply-To: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r792654668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,87 @@
> [...]
> +        '';
> +      };
> +
> +      maxSwapSize = mkOption {
> +        type = types.nullOr types.int;
> +        default = null;
> +        description = ''
> +          Maximum size of a swapfile.

I think it would be great to explain what happens when this is set to null. Same for minSwapSize.
