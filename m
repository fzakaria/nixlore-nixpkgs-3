From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix pam_kwallet5 integration
Date: Wed, 23 Aug 2017 11:50:47 +0000
Message-ID: <28470.rc134728693@nixpkgs.nixlore.dev>
In-Reply-To: <28470.patch.2e65e2df94b3@nixpkgs.nixlore.dev>
References: <28470@nixpkgs.nixlore.dev> <28470.patch.2e65e2df94b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28470#discussion_r134728693
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -281,7 +281,7 @@ let
>                  "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
>                ${optionalString cfg.enableKwallet
>                  ("auth optional ${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so" +
> -                 " kwalletd=${pkgs.libsForQt5.kwallet}/bin/kwalletd5")}
> +                 " kwalletd=${pkgs.libsForQt5.kwallet.bin}/bin/kwalletd5")}

Can I suggest to use `lib.getBin pkgs.libsForQt5.kwallet` instead? That would ensure that the correct path is found even if the outputs of `kwallet` change later.
