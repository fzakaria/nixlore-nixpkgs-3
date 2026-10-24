From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Sat, 24 Oct 2026 13:26:55 +0000
Message-ID: <565770.rc4367262227@nixpkgs.nixlore.dev>
In-Reply-To: <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4367262227
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024132655.um09DI8MpW-lT7_iO51-oqvK0im5q9gkJ1ZymdhedFs@z>

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -327,11 +338,75 @@ in
> [...]
>            can observe failed login attempts.
>            This module sets it to `"VERBOSE"` if
> -          not set otherwise, so enabling fail2ban can make SSH logs
> +          not set otherwise, so enabling Fail2ban can make SSH logs
>            more verbose.
> +
> +          IMPORTANT: When specifying multiline values make sure all lines
> +          (except the first one) are indented to prevent them from being

Does it matter how much it's indented, or whether the indentation is consistent? It might be worth specifying.
