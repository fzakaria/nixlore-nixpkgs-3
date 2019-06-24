From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Mon, 24 Jun 2019 17:48:08 +0000
Message-ID: <63634.rc296840042@nixpkgs.nixlore.dev>
In-Reply-To: <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296840042
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,265 @@
> [...]
> +      environment.MOODLE_CONFIG = moodleConfig;
> +      script = ''
> +        ${pkgs.php}/bin/php ${cfg.package}/share/moodle/admin/cli/check_database_schema.php || \
> +        ${pkgs.php}/bin/php ${cfg.package}/share/moodle/admin/cli/install_database.php \
> +          --agree-license \
> +          --adminpass=${cfg.initialPassword}
> +
> +        true

What's this for? To ignore the possible non-zero return codes of the previous statements?
