From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sun, 14 Apr 2019 12:11:05 +0000
Message-ID: <21860.rc275153922@nixpkgs.nixlore.dev>
In-Reply-To: <21860.rc275153474@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev> <21860.rc275153474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#discussion_r275153922
X-GitHub-Login: outergod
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

Yes, but good job spotting that!

The dash means that PAM will not log to the system if the referenced module is missing. From pam.conf(5):

```
If the type value from the list above is prepended with a - character the PAM library
will not log to the system log if it is not possible to load the module because it is
missing in the system. This can be useful especially for modules which are not
always installed on the system and are not required for correct authentication and
authorization of the login session.
```

But since we positively expect the module to be present, we do want to log if it is missing.

The original line with the dash present was copypasta from Fedora's `gdm` package, were the file is not generated dynamically and the module is indeed not guaranteed to be present.
