From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 04 Feb 2020 22:06:22 +0000
Message-ID: <72060.rc374950144@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc371380335@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc371380335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r374950144
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +      systemd.services.sanoid = {
> +        description = "Sanoid snapshot service";
> +        serviceConfig = {
> +          ExecStartPre = map (pool: lib.escapeShellArgs [
> +            "+/run/booted-system/sw/bin/zfs" "allow"
> +            cfg.user "snapshot,destroy" pool
> +          ]) pools;

Awesome, sanoid is looking great now. Does `zfs allow` also work for syncoid? If so there wouldn't be a need for a `user` option (unless you kept it because of a certain use case?)
