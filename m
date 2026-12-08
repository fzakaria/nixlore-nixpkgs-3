From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 19:42:52 +0000
Message-ID: <565770.rc4846655342@nixpkgs.nixlore.dev>
In-Reply-To: <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4846655342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208194252.if8nyr91dSaGucxWXRd2spmNAZoMZAA3lWf0d-G4AmQ@z>

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -320,18 +331,81 @@ in
> [...]
> +                _groupsre = '''(?:(?:,?\s*"\w+":(?:"[^"]+"|\w+))*)''';
> +                failregex = '''
> +                  ^%(__prefix_line)s\{%(_groupsre)s,?\s*"remoteAddr":"<HOST>"%(_groupsre)s,?\s*"message":"Login failed:
> +                    ^%(__prefix_line)s\{%(_groupsre)s,?\s*"remoteAddr":"<HOST>"%(_groupsre)s,?\s*"message":"Two-factor challenge failed:
> +                    ^%(__prefix_line)s\{%(_groupsre)s,?\s*"remoteAddr":"<HOST>"%(_groupsre)s,?\s*"message":"Trusted domain error.
> +                ''';
> +                datepattern = ''',?\s*"time"\s*:\s*"%%Y-%%m-%%d[T ]%%H:%%M:%%S(%%z)?"''';
> +                journalmatch = "_SYSTEMD_UNIT=phpfpm-nextcloud.service";

I would not add a copy-able example here, otherwise we need to maintain it.
