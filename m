From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add optional pam_kwallet5 integration
Date: Thu, 16 Feb 2017 06:11:23 +0000
Message-ID: <22813.rc101451212@nixpkgs.nixlore.dev>
In-Reply-To: <22813.rc101434044@nixpkgs.nixlore.dev>
References: <22813@nixpkgs.nixlore.dev> <22813.rc101434044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22813#discussion_r101451212
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -262,12 +273,14 @@ let
> [...]
> +          (optionalString (cfg.unixAuth && (config.security.pam.enableEcryptfs || cfg.pamMount || cfg.enableKwallet)) ''
>                auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth
>                ${optionalString config.security.pam.enableEcryptfs
>                  "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
>                ${optionalString cfg.pamMount
>                  "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
> +              ${optionalString cfg.enableKwallet
> +                "auth optional ${pkgs.kde5.kwallet-pam}/lib/security/pam_kwallet5.so auto_start"}

Even better, it turns out that `auto_start` does absolutely nothing with pam_kwallet.  It appears that it was accidentally copied over from the pam_gnome_keyring config at some point, and that tidbit has been repeated in many places around the net ever since.
