From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Tue, 20 Oct 2020 20:21:17 +0000
Message-ID: <35536.rc508813418@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc181696904@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc181696904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r508813418
X-GitHub-Login: griff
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

@wmertens I looked at the Sieve RFC and from that it seems that while a sieve script can start with `/` it has to start with `/*` in that case which is obviously not a valid store path. So I am working on an update for this PR the resolves merge conflicts and supports having both text and path attributes for Sieve scripts.
