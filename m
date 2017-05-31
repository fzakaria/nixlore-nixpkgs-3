From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: Fix using qtile together with desktop
Date: Wed, 31 May 2017 23:36:33 +0000
Message-ID: <26277.rc119500105@nixpkgs.nixlore.dev>
In-Reply-To: <26277.patch.ff52233bcaf4@nixpkgs.nixlore.dev>
References: <26277@nixpkgs.nixlore.dev> <26277.patch.ff52233bcaf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26277#discussion_r119500105
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -15,7 +15,7 @@ in
>      services.xserver.windowManager.session = [{
>        name = "qtile";
>        start = ''
> -        ${pkgs.qtile}/bin/qtile
> +        ${pkgs.qtile}/bin/qtile &

Can you add more context, how the bug becomes visible?
