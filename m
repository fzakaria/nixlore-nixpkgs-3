From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: fix acme folder permissions
Date: Mon, 08 May 2017 18:49:58 +0000
Message-ID: <25617.rc115324135@nixpkgs.nixlore.dev>
In-Reply-To: <25617.rc115322651@nixpkgs.nixlore.dev>
References: <25617@nixpkgs.nixlore.dev> <25617.rc115322651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25617#discussion_r115324135
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -185,12 +185,15 @@ in
> [...]
> +                    chmod 755 '${cfg.directory}'
>                      if [ ! -d '${cpath}' ]; then
>                        mkdir '${cpath}'
>                      fi
>                      chmod ${rights} '${cpath}'
>                      chown -R '${data.user}:${data.group}' '${cpath}'
> +                    mkdir -p '${data.webroot}/.acme-challenges/'
> +                    chown -R '${data.user}:${data.group}' '${data.webroot}/.acme-challenges'

ups
