From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: Plasma 5 tests and warnings
Date: Thu, 02 Mar 2017 13:44:47 +0000
Message-ID: <23388.rc103926013@nixpkgs.nixlore.dev>
In-Reply-To: <23388.patch.dcee54c935f8@nixpkgs.nixlore.dev>
References: <23388@nixpkgs.nixlore.dev> <23388.patch.dcee54c935f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23388#discussion_r103926013
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
> @@ -17,7 +17,8 @@ import ./make-test.nix ({ pkgs, ...} :
>          user = "alice";
>        };
>      };
> -    services.xserver.desktopManager.kde5.enable = true;
> +    services.xserver.desktopManager.plasma5.enable = true;
> +    services.xserver.desktopManager.default = "plasma5";

Does this mean users need to put this in their configuration now?
