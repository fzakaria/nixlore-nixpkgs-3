From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automysqlinit: init at 3.0_rc6
Date: Tue, 16 Apr 2019 01:53:14 +0000
Message-ID: <59381.rc275604644@nixpkgs.nixlore.dev>
In-Reply-To: <59381.rc275482052@nixpkgs.nixlore.dev>
References: <59381@nixpkgs.nixlore.dev> <59381.rc275482052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59381#discussion_r275604644
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/automysqlbackup.nix b/nixos/modules/services/backup/automysqlbackup.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  # implementation
> +  config = mkIf cfg.enable {
> +
> +    services.automysqlbackup.config = mapAttrs (name: mkDefault) {
> +      mysql_dump_username = user;
> +      mysql_dump_host = "localhost";
> +      backup_dir = "/var/backup/mysql";

I hope the message I have written is acceptable.
