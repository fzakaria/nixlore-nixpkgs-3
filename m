From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Thu, 10 Jan 2019 18:23:14 +0000
Message-ID: <52096.rc246869514@nixpkgs.nixlore.dev>
In-Reply-To: <52096.rc246035750@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev> <52096.rc246035750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#discussion_r246869514
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/davmail.nix b/nixos/modules/services/mail/davmail.nix
> @@ -0,0 +1,36 @@
> [...]
> +    config = mkIf cfg.enable {
> +      systemd.services.davmail = {
> +        description = "DavMail POP/IMAP/SMTP Exchange Gateway";
> +        serviceConfig = {
> +          Type = "simple";
> +          ExecStart = "${pkgs.davmail}/bin/davmail"
> +            + optionalString (cfg.configFile != null) " ${cfg.configFile}";
> +          Restart = "on-failure";

I just pushed changes to address your other comments. I'll test out `DynamicUser` when I get a chance.
