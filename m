From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 16:51:43 +0000
Message-ID: <55413.rc277774711@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277774711
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +        }
> +      '';
> +      description = ''
> +        The configuration of bitwarden_rs is done through environment variables,
> +        therefore the names are converted from camel case (e.g. disable2FARemember)
> +        to upper case snake case (e.g. DISABLE_2FA_REMEMBER).
> +        In this conversion digits (0-9) are handled just like upper case characters,
> +        so foo2 would be converted to FOO_2.

Does the conversion also handle the case of the keys already being environment variables? If so that could also be mentioned here.
