From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: fix acme folder permissions
Date: Wed, 10 May 2017 01:11:04 +0000
Message-ID: <25617.rc115636876@nixpkgs.nixlore.dev>
In-Reply-To: <25617.rc115318854@nixpkgs.nixlore.dev>
References: <25617@nixpkgs.nixlore.dev> <25617.rc115318854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25617#discussion_r115636876
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -185,12 +185,15 @@ in
>                    path = [ pkgs.simp_le ];
>                    preStart = ''
>                      mkdir -p '${cfg.directory}'
> -                    chown -R '${data.user}:${data.group}' '${cfg.directory}'
> +                    chown root:root '${cfg.directory}'

This is fine because it's the top-level directory, by default `/var/lib/acme`.
