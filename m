From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 03:56:28 +0000
Message-ID: <55413.rc277510590@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277510590
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      default = null;
> +      description = ''
> +        The folder under which ${description} will backup its persistent data.
> +      '';
> +    };
> +
> +    backupUser = mkOption {
> +      type = str;

Since the only place where this user/group is used is in `systemd.services.*.serviceConfig.{User,Group}`, the user can actually configure this just via those options. You just need to do `systemd.services.backup-bitwarden_rs.User = mkDefault "bitwarden_rs";`, and then there's no need for these 2 option anymore.
