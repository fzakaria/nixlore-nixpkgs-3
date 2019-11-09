From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Sat, 09 Nov 2019 15:51:27 +0000
Message-ID: <35536.rc344449793@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc181696904@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc181696904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r344449793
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

@wmertens I know. I guess I just like `writeText` more than `fileContents`.

I have considered supporting both `strings` and `path` by making the value an `attrset` like `environment.etc` or `services.rspamd.locals` but a `listOf attrset` is not as nice to work with as the named submodules like `environment.etc` and `services.rspamd.locals`.
