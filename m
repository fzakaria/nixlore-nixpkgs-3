From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 19:42:28 +0000
Message-ID: <565770.rc4846650467@nixpkgs.nixlore.dev>
In-Reply-To: <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4846650467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208194228.QF-rB4duFeBn8PMwziqGRE30ClNxQ9rk-B_0z3v3u8U@z>

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -320,18 +331,81 @@ in
> [...]
> +          The configurations of additional Fail2ban "actions", which
> +          contain commands to be executed upon certain events.
> +
> +          The resulting configuration files have a `.local` suffix, which
> +          results in actions distributed alongside Fail2ban being
> +          overridden (but not replaced) should they carry the same name.
> +
> +          IMPORTANT: When specifying multiline values make sure all lines

Please also use ::: {.important} here
