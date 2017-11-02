From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Thu, 02 Nov 2017 20:50:44 +0000
Message-ID: <30517.rc148655874@nixpkgs.nixlore.dev>
In-Reply-To: <30517.rc148635822@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev> <30517.rc148635822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#discussion_r148655874
X-GitHub-Login: Ma27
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

agreed. Added another sentence which mentions the `plainX` option ...
