From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Mon, 16 Apr 2018 13:22:11 +0000
Message-ID: <35536.rc181731152@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc181696904@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc181696904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r181731152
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

Because the sieve script needs to be written to a file no matter what and as a user of this module I can prefer to store my sieve scripts either in files or inline in the configuration.

If I prefer to store my sieve scripts in files and the option is a path I can just provide the path to the sieve script. And if I prefer to store my sieve scripts inline in the configuration I can simply use the `writeText` builder.

On the other hand if this option was a string and I prefer to store my sieve scripts in files I would have to use `fileContents` to load the data from the file, only for the module to write that content to a different file which seems a waste.

I will also admit that my personal preference is to store my sieve scripts in files so that things like syntax highlighting work.
