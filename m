From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trezor-agent: add systemd service
Date: Wed, 27 Sep 2017 06:55:45 +0000
Message-ID: <29831.rc141257256@nixpkgs.nixlore.dev>
In-Reply-To: <29831.patch.2ed846b29a04@nixpkgs.nixlore.dev>
References: <29831@nixpkgs.nixlore.dev> <29831.patch.2ed846b29a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29831#discussion_r141257256
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -96,6 +118,19 @@ in
> [...]
>        }
>      ];
> -  };
> +  } // (mkIf cfg.trezor-agent.enable  {
> +    systemd.user.services.trezor-agent = {
> +      description = "Trezor GnuPG Agent";
> +
> +      wantedBy = [ "multi-user.target" ];

multi-user.target isn't a valid target for user sessions.
