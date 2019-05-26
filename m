From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Sun, 26 May 2019 19:51:53 +0000
Message-ID: <40167.rc287611899@nixpkgs.nixlore.dev>
In-Reply-To: <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r287611899
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,63 @@
> [...]
> +            --log.file ${cfg.dataDir}/arangodb.log \
> +            --working-directory ${cfg.dataDir}
> +        '';
> +
> +      serviceConfig = {
> +        User = "arangodb";
> +        Group = "arangodb";
> +        PermissionsStartOnly = true;

This is deprecated so please do not use. Your best alternatives are either hard coding the `database.directory`/`dataDir` to something like `/var/lib/arangodb` or user `systemd.tmpfiles.rules`.

See https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264065847 for some discussion on the topic.
