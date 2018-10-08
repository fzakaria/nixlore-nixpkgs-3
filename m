From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Mon, 08 Oct 2018 17:38:39 +0000
Message-ID: <48049.rc223444578@nixpkgs.nixlore.dev>
In-Reply-To: <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r223444578
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    extraConfig = mkOption {
> +      type = types.str;
> +      default = ''
> +        <?php
> +
> +        $config = array();
> +        $config['db_dsnw'] = 'pgsql://roundcube:pass@localhost/roundcubemail';

I don't think we should have an hard-coded host + hard-coded password here. This should be make configurable and defaulting to unix sockets also makes password unnecessary:  `pgsql://roundcube@unix(/tmp)/roundcubemail` (this is untested and adapted from: https://serverfault.com/questions/215471/roundcube-cant-connect-to-postgresql-database)
