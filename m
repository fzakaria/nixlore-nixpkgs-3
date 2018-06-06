From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munge: run munge as user munge instead of root.
Date: Wed, 06 Jun 2018 16:01:11 +0000
Message-ID: <41509.rc193466126@nixpkgs.nixlore.dev>
In-Reply-To: <41509.patch.6363016aa71f@nixpkgs.nixlore.dev>
References: <41509@nixpkgs.nixlore.dev> <41509.patch.6363016aa71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41509#discussion_r193466126
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
> @@ -44,14 +52,20 @@ in
>        preStart = ''
>          chmod 0700 ${cfg.password}
>          mkdir -p /var/lib/munge -m 0711
> +        chown munge:munge /var/lib/munge

Good point.
