From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Tue, 25 Jun 2019 01:52:24 +0000
Message-ID: <63634.rc296978575@nixpkgs.nixlore.dev>
In-Reply-To: <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.patch.3bd03d2c0aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296978575
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,302 @@
> [...]
> +
> +    systemd.services.moodle-init = {
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "phpfpm-moodle.service" ];
> +      after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
> +      environment.MOODLE_CONFIG = moodleConfig;
> +      script = ''
> +        ${pkgs.php}/bin/php ${cfg.package}/share/moodle/admin/cli/check_database_schema.php && rc=$? || rc=$?

Just in case I ever wonder where I got this: https://superuser.com/a/1217786
