From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Fri, 08 Nov 2019 10:19:34 +0000
Message-ID: <63613.rc344106086@nixpkgs.nixlore.dev>
In-Reply-To: <63613.patch.5ea566dbddc8@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev> <63613.patch.5ea566dbddc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#discussion_r344106086
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -228,8 +231,9 @@ in
> [...]
>                      Group = data.group;
>                      PrivateTmp = true;
> +                    EnvironmentFile = data.credentialsFile;
>                    };
> -                  path = with pkgs; [ simp_le systemd ];
> +                  path = with pkgs; [ lego systemd ];
>                    preStart = ''
>                      mkdir -p '${cfg.directory}'

should this be: `mkdir -p '${cfg.cpath}'` ?
