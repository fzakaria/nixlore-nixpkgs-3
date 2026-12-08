From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 19:42:08 +0000
Message-ID: <565770.rc4846646105@nixpkgs.nixlore.dev>
In-Reply-To: <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4846646105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208194208.JfGBrlN1e6MSlmwFbhcORlVZmzvZpr5tAxh4BoGwnPc@z>

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -320,18 +331,81 @@ in
> [...]
> +          `"VERBOSE"` or higher so that Fail2ban
>            can observe failed login attempts.
>            This module sets it to `"VERBOSE"` if
> -          not set otherwise, so enabling fail2ban can make SSH logs
> +          not set otherwise, so enabling Fail2ban can make SSH logs
>            more verbose.
> +
> +          IMPORTANT: When specifying multiline values make sure all lines

```suggestion
          ::: {.important}
          When specifying multi-line values make sure all lines,
          except the first one, are indented to prevent them from being
          parsed as separate key-value pairs by Fail2ban.
          :::
```
