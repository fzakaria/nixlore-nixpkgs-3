From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add defaults option
Date: Sat, 08 Dec 2018 15:48:07 +0000
Message-ID: <49506.rc240008310@nixpkgs.nixlore.dev>
In-Reply-To: <49506.patch.769f80eddd8e@nixpkgs.nixlore.dev>
References: <49506@nixpkgs.nixlore.dev> <49506.patch.769f80eddd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49506#discussion_r240008310
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -394,6 +394,8 @@ let
>                "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
>            ${optionalString (config.virtualisation.lxc.lxcfs.enable)
>                 "session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all"}
> +
> +          ${optionalString (config.security.pam.defaults != null) ("# Lines appended via security.pam.defaults.\n" + config.security.pam.defaults)}

I'd use a multiline string here, Placing the entire config into one line is IMHO less readable.

This may look like this then:

``` nix
''
  # ...

  ${optionalString (config.security.pam.defaults != null) ''
    # your extra config
    ${config.security.pam.defaults}
  ''}
''
```
