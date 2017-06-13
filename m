From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2017-04-11 -> 1.0.5
Date: Tue, 13 Jun 2017 20:50:46 +0000
Message-ID: <26541.rc121793233@nixpkgs.nixlore.dev>
In-Reply-To: <26541.rc121790629@nixpkgs.nixlore.dev>
References: <26541@nixpkgs.nixlore.dev> <26541.rc121790629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26541#discussion_r121793233
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/browserpass.nix b/nixos/modules/programs/browserpass.nix
> @@ -6,21 +6,17 @@ with lib;
> [...]
> -        default = false;
> -        type = types.bool;
> -        description = ''
> -          Whether to install the NativeMessaging configuration for installed browsers.
> -        '';
> -      };
> -    };
> +    programs.browserpass.enable = mkEnableOption "the NativeMessaging configuration for installed browsers.";

Yes, I could not get it to work with firefox. b4caf7a11e8943e0263df41ba8dd9f21ff18f58e looks like it tried to add firefox support but from what I can see it does not affect the NixOS module.
