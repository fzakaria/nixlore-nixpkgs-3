From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde5: fix error message in "Add Printer" dialog
Date: Thu, 19 Jan 2017 01:03:58 +0000
Message-ID: <21977.rc96772287@nixpkgs.nixlore.dev>
In-Reply-To: <21977.patch.6a52a130deba@nixpkgs.nixlore.dev>
References: <21977@nixpkgs.nixlore.dev> <21977.patch.6a52a130deba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21977#discussion_r96772287
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
> @@ -229,6 +229,8 @@ in
>        # Enable helpful DBus services.
>        services.udisks2.enable = true;
>        services.upower.enable = config.powerManagement.enable;
> +      services.dbus.packages =

@bjornfor The D-Bus service should be installed automatically already; have you checked if this is the case?

EDIT: Sorry, I was confused. This is fine.
