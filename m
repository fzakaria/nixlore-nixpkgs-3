From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sun, 14 Apr 2019 12:24:23 +0000
Message-ID: <21860.rc275154530@nixpkgs.nixlore.dev>
In-Reply-To: <21860.rc275153474@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev> <21860.rc275153474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#discussion_r275154530
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -410,6 +410,8 @@ let
>                "password sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass"}
>            ${optionalString config.services.samba.syncPasswordsByPam
>                "password optional ${pkgs.samba}/lib/security/pam_smbpass.so nullok use_authtok try_first_pass"}
> +          ${optionalString cfg.enableGnomeKeyring
> +              "password optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok"}

Yes that makes perfect sense in nixos not to have the dash. 

Thanks for explaining :smile:
