From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 19:43:27 +0000
Message-ID: <565770.rc4846662552@nixpkgs.nixlore.dev>
In-Reply-To: <565770.patch.8f9f3d57c453@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.patch.8f9f3d57c453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4846662552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208194327.TtDf1TgnjCfo-GQVOF_Hmki6_sabcz36kToFNmwKcCY@z>

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -357,30 +431,41 @@ in
> [...]
> -      restartTriggers = [
> -        fail2banConf
> -        jailConf
> -        pathsConf
> -      ];
> +      restartTriggers =
> +        let
> +          generatedFiles = etcEntries: map (entry: entry.source) (lib.attrValues etcEntries);

Maybe we can use mapAttrs(') here?
