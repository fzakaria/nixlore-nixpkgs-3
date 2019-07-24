From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 05:37:11 +0000
Message-ID: <65245.rc306633740@nixpkgs.nixlore.dev>
In-Reply-To: <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r306633740
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -69,5 +69,71 @@ let
> [...]
> +      $machine->fail("sudo -u backup ls ${dataDir}");
> +
> +      $machine->succeed("${c1}/bin/switch-to-configuration test >&2");
> +      $machine->succeed("journalctl -u postgresql | grep -q -i stopped"); # was restarted
> +      $machine->succeed("echo select 1 | sudo -u postgres psql"); # works after restart
> +      $machine->succeed("sudo -u backup ls ${dataDir}");
> +
> +      # This tests a hack for PG <11: restore permissions to 0700 just before PG starts

I'm not sure whether we have to test this workaround.
