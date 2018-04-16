From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Mon, 16 Apr 2018 11:04:06 +0000
Message-ID: <35536.rc181696904@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r181696904
X-GitHub-Login: uwap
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

What is the reason to ask for a path to a sieve script instead of an actual string containing the sieve script here?
