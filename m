From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flatten nested kdeWrappers
Date: Mon, 02 Jan 2017 19:27:11 +0000
Message-ID: <21466.rc94341228@nixpkgs.nixlore.dev>
In-Reply-To: <21466.patch.1dceb2290cb9@nixpkgs.nixlore.dev>
References: <21466@nixpkgs.nixlore.dev> <21466.patch.1dceb2290cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21466#discussion_r94341228
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
> @@ -31,204 +31,224 @@ in
> [...]
> +        }
>        ];
> -    };
>  
> -    security.pam.services.kde = { allowNullPassword = true; };
> +      environment.systemPackages =
> +        [
> +          # kde5.dolphin-plugins

This comment shouldn't be needed anymore.
