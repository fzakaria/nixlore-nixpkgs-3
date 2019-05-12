From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add defaults option
Date: Sun, 12 May 2019 20:28:13 +0000
Message-ID: <49506.rc283153071@nixpkgs.nixlore.dev>
In-Reply-To: <49506.patch.769f80eddd8e@nixpkgs.nixlore.dev>
References: <49506@nixpkgs.nixlore.dev> <49506.patch.769f80eddd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49506#discussion_r283153071
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -426,6 +426,11 @@ let
>                "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
>            ${optionalString (config.virtualisation.lxc.lxcfs.enable)
>                 "session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all"}
> +
> +          ${optionalString (config.security.pam.defaults != null) ''
> +            ("# Lines appended via security.pam.defaults.

Invalid characters `("`.

```
May 12 15:07:17 nixos sudo[15510]: PAM (sudo) illegal module type: ("
May 12 15:07:17 nixos sudo[15510]: PAM (sudo) no control flag supplied
May 12 15:07:17 nixos sudo[15510]: PAM (sudo) no module name supplied
```
