From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Mon, 26 Aug 2019 19:09:46 +0000
Message-ID: <67522.rc317753448@nixpkgs.nixlore.dev>
In-Reply-To: <67522.patch.7820be7a8fa6@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev> <67522.patch.7820be7a8fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#discussion_r317753448
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -238,6 +238,8 @@ in
>        services.dbus.packages =
>          optional config.services.printing.enable pkgs.system-config-printer;
>  
> +      services.avahi.enable = true;

This might be better as a mkDefault. As long as gnome3 still works without avahi, I would avoid forcing users to use.
