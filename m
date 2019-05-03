From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/deepin: use only one module for deepin services
Date: Fri, 03 May 2019 03:35:15 +0000
Message-ID: <59943.rc280656926@nixpkgs.nixlore.dev>
In-Reply-To: <59943.rc278122399@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev> <59943.rc278122399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943#discussion_r280656926
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
> @@ -0,0 +1,101 @@
> [...]
> +      users.users.deepin-daemon = {
> +        description = "Deepin daemon user";
> +        group = "deepin-daemon";
> +        isSystemUser = true;
> +      };
> +
> +      security.pam.services.deepin-auth-keyboard.text = ''
> +        # original at ${pkgs.deepin.dde-daemon}/etc/pam.d/deepin-auth-keyboard

I did not found any similar case in nixpkgs. There is only one mention of `pam-configs` (in `./pkgs/tools/security/chaps/default.nix`), but it is unrelated.
