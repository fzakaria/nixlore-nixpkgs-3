From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Fri, 07 Aug 2020 17:31:37 +0000
Message-ID: <48740.rc467175560@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467175560
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +          if [ ! -d "$dbdir" ]; then
> +            mkdir -p "$dbdir"
> +          fi
> +
> +          # confdir needs to be writable so that mirakurun can autogenerate
> +          # channel/tuner configuration if one doesn't exist
> +          for dir in "$confdir" "$dbdir"; do
> +            chown -R "${username}:${groupname}" "$dir"

The database directory could be configured with `StateDirectory` (`man systemd.exec`) instead of this prestart script. And the conf dir could be done with the `systemd.tmpfiles.rules` option.
