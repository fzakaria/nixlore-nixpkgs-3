From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2017-04-11 -> 1.0.5
Date: Thu, 15 Jun 2017 14:26:20 +0000
Message-ID: <26541.rc122216385@nixpkgs.nixlore.dev>
In-Reply-To: <26541.rc121790629@nixpkgs.nixlore.dev>
References: <26541@nixpkgs.nixlore.dev> <26541.rc121790629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26541#discussion_r122216385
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

If I understand correctly that would be implemented in the firefox [wrapper](https://github.com/NixOS/nixpkgs/blob/700d6186a30e9e8118a6b319f12cb5cfb9d086bd/pkgs/applications/networking/browsers/firefox/wrapper.nix). Let's merge this first and open another issue if desired since we didn't have firefox support before this PR.
