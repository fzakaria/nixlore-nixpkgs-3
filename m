From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:08:09 +0000
Message-ID: <88767.rc433552163@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.217ff74017db@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.217ff74017db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433552163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
> @@ -0,0 +1,58 @@
> [...]
> +        auth    requisite       pam_nologin.so
> +        auth    optional        ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
> +      '';
> +    };
> +
> +    security.pam.services.gdm.enableGnomeKeyring = true;
> +
> +    environment.systemPackages = [ pkgs.phoc pkgs.phosh pkgs.squeekboard oskItem ];

Could you make it one per line?
