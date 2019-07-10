From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg: add portal option
Date: Wed, 10 Jul 2019 23:04:46 +0000
Message-ID: <64575.rc302306760@nixpkgs.nixlore.dev>
In-Reply-To: <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
References: <64575@nixpkgs.nixlore.dev> <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64575#discussion_r302306760
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -20,12 +20,7 @@ in {
> [...]
>          description = ''
> -          List of additional portals to add to path. Portals allow interaction
> -          with system, like choosing files or taking screenshots. At minimum,
> -          a desktop portal implementation should be listed. GNOME already
> -          adds <package>xdg-desktop-portal-gtk</package>; for KDE, there
> -          is <package>xdg-desktop-portal-kde</package>. Other desktop
> -          environments will probably want to do the same.
> +          DEPRECATED,please use <literal>xdg.portal.extraPortals</literal>

Perhaps just delete it and use [mkRenamedOptionModule](https://github.com/NixOS/nixpkgs/blob/2143f6f34fb715e8d987624fd1d5b087edb1e487/nixos/modules/rename.nix)?
