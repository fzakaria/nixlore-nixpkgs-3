From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huginn: init at 2016-09-14
Date: Mon, 10 Oct 2016 22:31:01 +0000
Message-ID: <18590.rc82695168@nixpkgs.nixlore.dev>
In-Reply-To: <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev> <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590#discussion_r82695168
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/huginn.nix b/nixos/modules/services/misc/huginn.nix
> @@ -0,0 +1,728 @@
> [...]
> +	      psql postgres -c "CREATE ROLE huginn WITH LOGIN CREATEDB NOCREATEROLE NOCREATEUSER ENCRYPTED PASSWORD '`cat ${cfg.statePath}/db-password`'"
> +	    else
> +              psql postgres -c "CREATE ROLE huginn WITH LOGIN CREATEDB NOCREATEROLE NOCREATEUSER ENCRYPTED PASSWORD '${cfg.databasePassword}'"
> +	    fi
> +            ${config.services.postgresql.package}/bin/createdb --owner ${cfg.databaseUser} ${cfg.databaseName} huginn  || true
> +	    if [ "${cfg.databasePassword}" = "" ]; then
> +	      echo "creating db"
> +              ${huginn-rake}/bin/huginn-rake db:create RAILS_ENV=production APP_SECRET_TOKEN="null" DATABASE_PASSWORD=`cat ${cfg.statePath}/db-password`

rake accepts multiple tasks at once: `${huginn-rake}/bin/huginn-rake db:create db:migrate db:seed`
