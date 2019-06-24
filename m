From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Mon, 24 Jun 2019 21:21:57 +0000
Message-ID: <63634.rc296920855@nixpkgs.nixlore.dev>
In-Reply-To: <63634.rc296840305@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.rc296840305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296920855
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,265 @@
> [...]
> +    systemd.services.moodle-init = {
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "phpfpm-moodle.service" ];
> +      after = optional cfg.database.createLocally "mysql.service";
> +      environment.MOODLE_CONFIG = moodleConfig;
> +      script = ''
> +        ${pkgs.php}/bin/php ${cfg.package}/share/moodle/admin/cli/check_database_schema.php || \
> +        ${pkgs.php}/bin/php ${cfg.package}/share/moodle/admin/cli/install_database.php \

I'm pretty sure `install_database.php` may only be run once, hence the `check_database.php` which will prevent `install_database.php` from being run when not needed.
