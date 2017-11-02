From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Thu, 02 Nov 2017 01:27:21 +0000
Message-ID: <30517.rc148425149@nixpkgs.nixlore.dev>
In-Reply-To: <30517.patch.2752358e8a69@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev> <30517.patch.2752358e8a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#discussion_r148425149
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -161,6 +161,14 @@ in
>          '';
>        };
>  
> +      plainX = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether the X11 session can be plain (without DM/WM) or not.

This description should explain that the Xsession is then used as a fallback.
