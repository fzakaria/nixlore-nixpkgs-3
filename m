From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 04 Jun 2020 09:49:42 +0000
Message-ID: <77734.rc435130387@nixpkgs.nixlore.dev>
In-Reply-To: <77734.rc413395026@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.rc413395026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r435130387
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
> @@ -0,0 +1,88 @@
> [...]
> +        Restart="on-failure";
> +        RestartSec=3;
> +        RestartPreventExitStatus=3;
> +      };
> +    };
> +
> +    systemd.user.services.onedriveLauncher = {
> +      wantedBy = [ systemdTargets."multi-user" ];

Replaced with `default.target`, which is required to aut0-start user services upon login.
