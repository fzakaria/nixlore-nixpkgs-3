From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document postgresql upgrade
Date: Tue, 17 Mar 2020 19:14:25 +0000
Message-ID: <82739.rc393911429@nixpkgs.nixlore.dev>
In-Reply-To: <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
References: <82739@nixpkgs.nixlore.dev> <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82739#discussion_r393911429
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -63,25 +53,83 @@ Type "help" for help.
> [...]
> +      (pkgs.writeScriptBin "upgrade-pg-cluster" ''
> +        set -x
> +        export OLDDATA="${config.services.postgresql.dataDir}"
> +        export NEWDATA="${newpg.dataDir}"
> +        export OLDBIN="${config.services.postgresql.package}/bin"
> +        export NEWBIN="${newpg.package}/bin"
> +
> +        install -d -m 0700 -o postgres -g postgres "$NEWDATA"

You may want to use `${config.service.postgresql.superUser}` here.
