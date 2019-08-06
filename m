From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 00:36:26 +0000
Message-ID: <65397.rc310842343@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309782196@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309782196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310842343
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +
> +        cp -f ${mainConfig} ${dataDir}/etc/sympa.conf
> +        DBPASS="$(head -n1 ${cfg.database.passwordFile})"
> +        if [ -n "$DBPASS" ]; then
> +            sed -e "s,#dbpass#,$DBPASS,g" \
> +                -i ${dataDir}/etc/sympa.conf
> +        else
> +            sed -e "/db_passwd.*#dbpass#/d" \

It removes the entire line containing the regexp when there's no password given. I've changed it not to use `sed`.
