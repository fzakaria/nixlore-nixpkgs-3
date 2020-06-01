From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Mon, 01 Jun 2020 09:59:04 +0000
Message-ID: <35536.rc433145550@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc181696904@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc181696904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r433145550
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -131,6 +247,60 @@ let
> [...]
> +          Name of a mailbox for which administrator scripts are configured.
> +          This setting supports wildcards with a syntax compatible with the
> +          IMAP LIST command, meaning that this setting can apply to multiple or
> +          even all ("*") mailboxes.
> +        '';
> +      };
> +      beforeScript = mkOption {
> +        type = types.nullOr types.path;

How about having both text and path attributes? Or, if a Sieve script can never be a single line starting with `/`, autodetect?
