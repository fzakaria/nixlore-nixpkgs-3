From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:04:16 +0000
Message-ID: <88767.rc433550994@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc433193102@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc433193102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433550994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
> @@ -0,0 +1,61 @@
> [...]
> +        #
> +        auth    requisite       pam_nologin.so
> +        auth    required        pam_succeed_if.so user != root quiet_success
> +        auth    required        pam_securetty.so
> +        auth    requisite       pam_nologin.so
> +        auth    optional        ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
> +      '';
> +    };

Is `security.pam.services.phosh.enableGnomeKeyring = true` not sufficient? Or even just enabling the gnome keyring NixOS module, which sets it for `/etc/pam.d/login`.
