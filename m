From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Fri, 31 Jan 2020 03:41:38 +0000
Message-ID: <72060.rc373304485@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc371380335@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc371380335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r373304485
X-GitHub-Login: lopsided98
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

`--cache-dir` and `--run-dir` are not passed because they default to the directories that systemd uses, although I could pass them to be explicit.

I did some testing with `DynamicUser` and it seems to work. I remove the privilege delegations in `ExecStopPost`, which should result in them being correctly cleaned up even if the service fails. My only concern is that if the service is interrupted (ie. by power failure, kernel panic) then the permissions won't be cleaned up. If systemd were to reuse this UID for another `DynamicUser` service, then that service would gain unintended ZFS permissions, which seems like a (admittedly rather hard to exploit) security vulnerability.

It should be possible to perform automatic privilege delegation for syncoid as well, although it is somewhat more complicated to extract the pool name and determine whether a target is local or remote.
