From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: run as non-root user by default
Date: Tue, 15 Aug 2017 11:46:06 +0000
Message-ID: <28189.rc133170961@nixpkgs.nixlore.dev>
In-Reply-To: <28189.rc133151448@nixpkgs.nixlore.dev>
References: <28189@nixpkgs.nixlore.dev> <28189.rc133151448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28189#discussion_r133170961
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -65,6 +70,18 @@ in
>          '';
>        };
>  
> +      user = mkOption {
> +        type = types.str;
> +        default = "syncserver";
> +        description = "User account under which syncserver runs.";
> +      };

Indeed I don't see good reasons for changing this, I just assumed it was standard procedure to have the user configurable. I'll remove the option for now and if someone needs it they can open an issue for it.
