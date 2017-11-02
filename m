From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Thu, 02 Nov 2017 19:24:40 +0000
Message-ID: <30517.rc148635822@nixpkgs.nixlore.dev>
In-Reply-To: <30517.patch.2752358e8a69@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev> <30517.patch.2752358e8a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#discussion_r148635822
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -552,6 +561,9 @@ in
>                  + "${toString (length primaryHeads)} heads set to primary: "
>                  + concatMapStringsSep ", " (x: x.output) primaryHeads;
>        })
> +      { assertion = cfg.desktopManager.default == "none" && cfg.windowManager.default == "none" -> cfg.plainX;
> +        message = "Either the desktop manager or the window manager shouldn't be `none`!";

The best error message is the error message which let you fix the issue which is being reported.
This message should include some hint to fix the configuration.
