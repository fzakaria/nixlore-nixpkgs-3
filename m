From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Thu, 10 Jan 2019 03:05:07 +0000
Message-ID: <52096.rc246623975@nixpkgs.nixlore.dev>
In-Reply-To: <52096.rc246035284@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev> <52096.rc246035284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#discussion_r246623975
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/davmail.nix b/nixos/modules/services/mail/davmail.nix
> @@ -0,0 +1,36 @@
> [...]
> +        DavMail is a POP/IMAP/SMTP/Caldav/Carddav/LDAP exchange gateway
> +        allowing users to use any mail/calendar client with an Exchange server.
> +      '';
> +
> +      configFile = mkOption {
> +        default = null;
> +        type = with types; nullOr path;
> +        description = "Path to the davmail configuration file.";

No default is needed if it doesn't make any sense without. The user will then get an error that they have to set this option.
