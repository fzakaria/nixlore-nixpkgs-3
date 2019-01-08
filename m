From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Tue, 08 Jan 2019 21:50:53 +0000
Message-ID: <52096.rc246164065@nixpkgs.nixlore.dev>
In-Reply-To: <52096.rc246035284@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev> <52096.rc246035284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#discussion_r246164065
X-GitHub-Login: sphaugh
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

davmail would be useless in this scenario. How would you suggest we provide a sane default?
