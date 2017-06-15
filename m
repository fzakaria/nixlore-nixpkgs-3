From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Thu, 15 Jun 2017 20:42:22 +0000
Message-ID: <26073.rc122308039@nixpkgs.nixlore.dev>
In-Reply-To: <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122308039
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piwik.nix b/nixos/modules/services/web-apps/piwik.nix
> @@ -0,0 +1,225 @@
> [...]
> +    users.extraGroups = [ { name = "${user}"; } ];
> +
> +    systemd.services.piwik_setup_update = {
> +      # everything needs to set up and up to date before piwik php files are executed
> +      requiredBy = [ "${phpExecutionUnit}.service" ];
> +      before = [ "${phpExecutionUnit}.service" ];
> +      # the update part of the script can only work if the database is already up and running
> +      requires = [ "${databaseService}" ];

Note that `"${foo}"` could be simplified to `foo`.
